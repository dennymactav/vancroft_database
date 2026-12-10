const snap = require("../config/midtrans");
const Order = require("../models/Order");

const createPayment = async (req, res) => {
  try {
    const { amount, name, email } = req.body;

    const orderId = `ORDER-${Date.now()}`;

    const order = await Order.create({
      orderId,
      amount,
      status: "PENDING",
    });

    const parameter = {
      transaction_details: {
        order_id: orderId,
        gross_amount: amount,
      },

      customer_details: {
        first_name: name,
        email,
      },

      item_details: [
        {
          id: "PRODUCT-001",
          price: amount,
          quantity: 1,
          name: "Product",
        },
      ],
    };

    const transaction = await snap.createTransaction(parameter);

    await order.update({
      paymentToken: transaction.token,
    });

    return res.status(201).json({
      success: true,
      orderId,
      token: transaction.token,
      redirectUrl: transaction.redirect_url,
    });
  } catch (error) {
    console.error(error);

    return res.status(500).json({
      success: false,
      message: "Failed to create payment",
    });
  }
};
export default createPayment;