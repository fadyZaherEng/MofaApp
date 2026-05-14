import 'package:flutter/material.dart';
import 'package:mofa/src/domain/entities/shared/filter.dart';
import 'package:mofa/src/domain/entities/shared/sort.dart';

@immutable
sealed class DelivrablesEvent {}

class GetDelivrablesEvent extends DelivrablesEvent {
  final int pageSize;
  final int skip;
  final bool isStart;

  GetDelivrablesEvent({
    required this.pageSize,
    required this.skip,
    this.isStart = false,
  });
}

class SearchDeliverablesEvent extends DelivrablesEvent {
  final String search;

  SearchDeliverablesEvent({required this.search});
}

class GetSortedDelivrablesEvent extends DelivrablesEvent {
  final Sort sort;

  GetSortedDelivrablesEvent({
    required this.sort,
  });
}

class FilterDelivrablesEvent extends DelivrablesEvent {
  final Filter filter;

  FilterDelivrablesEvent({required this.filter});
}
