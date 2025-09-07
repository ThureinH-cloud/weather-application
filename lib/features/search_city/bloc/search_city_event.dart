sealed class SearchCityEvent {}

class SearchRequestedEvent extends SearchCityEvent {
  final String city;
  SearchRequestedEvent({required this.city});
}
