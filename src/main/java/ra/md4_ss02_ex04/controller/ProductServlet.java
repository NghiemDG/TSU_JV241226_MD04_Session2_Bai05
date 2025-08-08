package ra.md4_ss02_ex04.controller;

import ra.md4_ss02_ex04.entity.Product;
import ra.md4_ss02_ex04.service.ProductManagement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "products", value = "/products")
public class ProductServlet extends HttpServlet {
    public ProductManagement productManagement = new ProductManagement() {

    };

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null || action.trim().isEmpty()) {
            action = "products";
        }
        switch (action) {
            case "products":
                req.setAttribute("products", productManagement.getAllProducts());
                req.getRequestDispatcher("/products.jsp").forward(req, resp);
                break;
            case "add-product":

            default:

                break;
        }

    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String productName = req.getParameter("product-name");
        String productDescription = req.getParameter("product-description");
        Float productPrice = Float.parseFloat(req.getParameter("product-price"));
        int productId = Integer.parseInt(req.getParameter("product-id"));
        String productImage = req.getParameter("product-image");
        productManagement.addProduct(new Product(productId, productName, productPrice, productDescription, productImage));
        resp.sendRedirect("/products");
    }
}
