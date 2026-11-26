import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_strings.dart';
import '../../../data/models/home_data.dart';
import '../../../data/models/listing_type.dart';
import '../../../data/repositories/home_repository.dart';
import 'home_state.dart';
import 'home_ui_types.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required HomeRepository repository})
      : _repository = repository,
        super(HomeState.initial());

  final HomeRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(status: HomeStatus.loading));
    try {
      final data = await _repository.fetchHomeData();
      emit(
        state.copyWith(
          status: HomeStatus.success,
          data: data,
          favoriteIds: _initialFavorites(data),
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: HomeStatus.failure,
          errorMessage: AppStrings.genericError,
        ),
      );
    }
  }

  void setFilter(PropertySectionType type, ListingFilter filter) {
    if (state.filterOf(type) == filter) return;

    final filters = Map.of(state.filters)..[type] = filter;
    final pageIndexes = Map.of(state.pageIndexes);
    final carousel = _carouselOf(type);
    if (carousel != null) pageIndexes[carousel] = 0;

    emit(state.copyWith(filters: filters, pageIndexes: pageIndexes));
  }

  void setPageIndex(CarouselId id, int index) {
    if (state.pageIndexOf(id) == index) return;
    emit(state.copyWith(pageIndexes: Map.of(state.pageIndexes)..[id] = index));
  }

  void toggleFavorite(String id) {
    final favorites = Set.of(state.favoriteIds);
    if (!favorites.add(id)) favorites.remove(id);
    emit(state.copyWith(favoriteIds: favorites));
  }

  void selectDestination(BottomNavDestination destination) {
    if (state.destination == destination) return;
    emit(state.copyWith(destination: destination));
  }

  // ───────── helpers ─────────
  Set<String> _initialFavorites(HomeData data) {
    return {
      for (final p in [
        ...data.featuredProperties,
        ...data.apartments,
        ...data.villas,
        ...data.duplexes,
      ])
        if (p.isFavorite) p.id,
      for (final project in data.projects)
        if (project.isFavorite) project.id,
    };
  }

  CarouselId? _carouselOf(PropertySectionType type) {
    switch (type) {
      case PropertySectionType.featured:
        return null;
      case PropertySectionType.apartments:
        return CarouselId.apartments;
      case PropertySectionType.villas:
        return CarouselId.villas;
      case PropertySectionType.duplex:
        return CarouselId.duplex;
    }
  }
}
