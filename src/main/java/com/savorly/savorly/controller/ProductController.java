package com.savorly.savorly.controller;

import com.savorly.savorly.model.Product;
import com.savorly.savorly.service.ProductService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/products")
public class ProductController {

    private final ProductService service;

    public ProductController(ProductService service) {
        this.service = service;
    }

    @GetMapping
    public List<Product> getAllProducts() {
        return service.getAllProducts();
    }

    @GetMapping("/search")
    public List<Product> searchProducts(
            @RequestParam String name) {

        return service.searchProducts(name);
    }

    @GetMapping("/category")
    public List<Product> getByCategory(
            @RequestParam String category) {

        return service.getByCategory(category);
    }
}