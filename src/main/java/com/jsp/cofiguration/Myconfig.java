package com.jsp.cofiguration;

	import org.springframework.context.annotation.Bean;
	import org.springframework.context.annotation.ComponentScan;
	import org.springframework.context.annotation.Configuration;
	import org.springframework.web.servlet.view.InternalResourceViewResolver;

	import jakarta.persistence.EntityManager;
	import jakarta.persistence.EntityManagerFactory;
	import jakarta.persistence.Persistence;

	@Configuration
	@ComponentScan(basePackages = "com.jsp")
	public class Myconfig {
		@Bean
		public EntityManagerFactory entityManagerFactory() {
			return Persistence.createEntityManagerFactory("jsp");
		}
		@Bean
		public EntityManager entityManager(EntityManagerFactory emf) {
			return emf.createEntityManager();
			
		}
		@Bean
		public InternalResourceViewResolver resolver() {
			InternalResourceViewResolver resolver=new InternalResourceViewResolver();
			resolver.setPrefix("/");
			resolver.setSuffix(".jsp");
			return resolver;
			
		}
		
		

	}



