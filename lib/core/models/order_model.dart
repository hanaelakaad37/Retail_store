class OrderModel {
  final String orderId;
  final String status;
  final String orderDate;
  final String orderPrice;

  const OrderModel({
    required this.orderId,
    required this.status,
    required this.orderDate,
    required this.orderPrice,
  });
}


final List<OrderModel> orders = [
  OrderModel(
    orderId: "Order #345",
    status: "Delivered",
    orderDate: "October 26, 2014",
    orderPrice: "\$700",
  ),
  OrderModel(
    orderId: "Order #346",
    status: "Cancelled",
    orderDate: "October 14, 2016",
    orderPrice: "\$452",
  ),
  OrderModel(
    orderId: "Order #347",
    status: "Delivered",
    orderDate: "July 26, 2017",
    orderPrice: "\$281",
  ),
];