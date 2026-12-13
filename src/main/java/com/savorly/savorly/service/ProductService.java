package com.savorly.savorly.service;

import com.savorly.savorly.model.Product;
import com.savorly.savorly.repository.ProductRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ProductService {

    private final ProductRepository repository;

    public ProductService(ProductRepository repository) {
        this.repository = repository;
    }

    public List<Product> getAllProducts() {
        return repository.findAll();
    }

    public List<Product> searchProducts(String name) {
        return repository.findByNameContainingIgnoreCase(name);
    }

    public List<Product> getByCategory(String category) {
        return repository.findByCategory(category);
    }
}