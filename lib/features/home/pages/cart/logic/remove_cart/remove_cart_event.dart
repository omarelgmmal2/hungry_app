part of 'remove_cart_bloc.dart';

@immutable
class RemoveCartEvents {}

class RemoveCartEvent extends RemoveCartEvents{
  final int id;

  RemoveCartEvent({required this.id});
}
