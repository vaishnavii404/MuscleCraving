<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dinner</title>

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>

<body>
<jsp:include page="/components/header.jsp" />

<main>
        <section class="container sections">
            <div class="text-center">
                <h2 class="headings mt-4 mb-3">DINNER</h2>
            </div>
            <div class="row row-cols-1 row-cols-md-2 row-cols-lg-4 g-4">
                <div class="col">
                    <div class="card" style="width: 18rem;">
                    <img src="./images/Background/dn-1.png" class="card-img-top" alt="img 1">
                    <div class="card-body">
                        <h5 class="card-title">Grilled Chicken with Sautéed Vegetables</h5>
                        <p class="card-text">A vibrant mix of soft-poached eggs and creamy avocado served over a bed of sautéed greens with a side of toasted sourdough.</p>
                    </div>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item">Calories 420 kcal</li>
                        <li class="list-group-item">Protein 18g</li>
                        <li class="list-group-item">Carbs 35g</li>
                        <li class="list-group-item">Fats 24g</li>
                    </ul>
                    <div class="card-body">
							<h5 class="text-success fw-bold">₹199</h5>
					</div>
                    <div
							class="card-body d-flex justify-content-between align-items-center">

							<div>
								<button class="btn btn-success add-btn"
									onclick="addToCart(this)">Add</button>

								<div class="quantity-box d-none mt-2">
									<button class="btn btn-danger btn-sm"
										onclick="decreaseQty(this)">-</button>
									<span class="mx-3 qty">1</span>
									<button class="btn btn-success btn-sm"
										onclick="increaseQty(this)">+</button>
								</div>
							</div>

							<button class="btn btn-warning" onclick="goToOrder(this)">Order</button>

						</div>
                </div>
                </div>

                <div class="col">
                    <div class="card" style="width: 18rem;">
                    <img src="./images/Background/dn-2.png" class="card-img-top" alt="img 1">
                    <div class="card-body">
                        <h5 class="card-title">Paneer Bhurji with Salad</h5>
                        <p class="card-text">A vibrant and wholesome breakfast featuring a slice of toasted multigrain bread topped with a perfectly fanned half-avocado.</p>
                    </div>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item">Calories 420 kcal</li>
                        <li class="list-group-item">Protein 18g</li>
                        <li class="list-group-item">Carbs 26g</li>
                        <li class="list-group-item">Fats 28g</li>
                    </ul>
                    <div class="card-body">
							<h5 class="text-success fw-bold">₹199</h5>
					</div>
                    <div
							class="card-body d-flex justify-content-between align-items-center">

							<div>
								<button class="btn btn-success add-btn"
									onclick="addToCart(this)">Add</button>

								<div class="quantity-box d-none mt-2">
									<button class="btn btn-danger btn-sm"
										onclick="decreaseQty(this)">-</button>
									<span class="mx-3 qty">1</span>
									<button class="btn btn-success btn-sm"
										onclick="increaseQty(this)">+</button>
								</div>
							</div>

							<button class="btn btn-warning" onclick="goToOrder(this)">Order</button>

						</div>
                </div>
                </div>

                <div class="col">
                    <div class="card" style="width: 18rem;">
                    <img src="./images/Background/dn-3.png" class="card-img-top" alt="img 1">
                    <div class="card-body">
                        <h5 class="card-title">Egg White Omelette with Vegetables</h5>
                        <p class="card-text">A balanced Asian-inspired bowl featuring protein-packed chicken, fresh sautéed greens, and a runny egg over a base of rice.</p>
                    </div>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item">Calories 550 kcal</li>
                        <li class="list-group-item">Protein 35g</li>
                        <li class="list-group-item">Carbs 55g </li>
                        <li class="list-group-item">Fats 22g </li>
                    </ul>
                    <div class="card-body">
							<h5 class="text-success fw-bold">₹199</h5>
					</div>
                    <div
							class="card-body d-flex justify-content-between align-items-center">

							<div>
								<button class="btn btn-success add-btn"
									onclick="addToCart(this)">Add</button>

								<div class="quantity-box d-none mt-2">
									<button class="btn btn-danger btn-sm"
										onclick="decreaseQty(this)">-</button>
									<span class="mx-3 qty">1</span>
									<button class="btn btn-success btn-sm"
										onclick="increaseQty(this)">+</button>
								</div>
							</div>

							<button class="btn btn-warning" onclick="goToOrder(this)">Order</button>

						</div>
                </div>
                </div>

                <div class="col">
                    <div class="card" style="width: 18rem;">
                    <img src="./images/Background/dn-4.png" class="card-img-top" alt="img 1">
                    <div class="card-body">
                        <h5 class="card-title">Grilled Fish with Broccoli</h5>
                        <p class="card-text"> A protein-packed slice of toasted whole-grain bread topped with creamy mashed avocado and a perfectly fried sunny-side-up egg.</p>
                    </div>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item">Calories 285 kcal</li>
                        <li class="list-group-item">Protein 12g</li>
                        <li class="list-group-item">Carbs 18g</li>
                        <li class="list-group-item">Fats 19g</li>
                    </ul>
                    <div class="card-body">
							<h5 class="text-success fw-bold">₹199</h5>
					</div>
                    <div
							class="card-body d-flex justify-content-between align-items-center">

							<div>
								<button class="btn btn-success add-btn"
									onclick="addToCart(this)">Add</button>

								<div class="quantity-box d-none mt-2">
									<button class="btn btn-danger btn-sm"
										onclick="decreaseQty(this)">-</button>
									<span class="mx-3 qty">1</span>
									<button class="btn btn-success btn-sm"
										onclick="increaseQty(this)">+</button>
								</div>
							</div>

							<button class="btn btn-warning" onclick="goToOrder(this)">Order</button>

						</div>
                </div>
                </div>

                <div class="col">
                    <div class="card" style="width: 18rem;">
                    <img src="./images/Background/dn-5.png" class="card-img-top" alt="img 1">
                    <div class="card-body">
                        <h5 class="card-title">Dal Roti with Salad</h5>
                        <p class="card-text">A refreshing blend of nutrient-dense kale, juicy cherry tomatoes, and bright orange segments tossed in a light dressing with boiled protien rich egg slices.</p>
                    </div>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item">Calories 180 kcal</li>
                        <li class="list-group-item">Protein 4g</li>
                        <li class="list-group-item">Carbs 22g</li>
                        <li class="list-group-item">Fats 9g</li>
                    </ul>
                    <div class="card-body">
							<h5 class="text-success fw-bold">₹199</h5>
					</div>
                    <div
							class="card-body d-flex justify-content-between align-items-center">

							<div>
								<button class="btn btn-success add-btn"
									onclick="addToCart(this)">Add</button>

								<div class="quantity-box d-none mt-2">
									<button class="btn btn-danger btn-sm"
										onclick="decreaseQty(this)">-</button>
									<span class="mx-3 qty">1</span>
									<button class="btn btn-success btn-sm"
										onclick="increaseQty(this)">+</button>
								</div>
							</div>

							<button class="btn btn-warning" onclick="goToOrder(this)">Order</button>

						</div>
                </div>
                </div>

                <div class="col">
                    <div class="card" style="width: 18rem;">
                    <img src="./images/Background/dn-6.png" class="card-img-top" alt="img 1">
                    <div class="card-body">
                        <h5 class="card-title">Chicken Stir Fry</h5>
                        <p class="card-text">A refreshing blend of peppery arugula, creamy burrata cheese, and sweet seasonal fruits topped with a burst of pomegranate seeds.</p>
                    </div>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item">Calories 310 kcal</li>
                        <li class="list-group-item">Protein 14g</li>
                        <li class="list-group-item">Carbs 12g</li>
                        <li class="list-group-item">Fats 23g</li>
                    </ul>
                    <div class="card-body">
							<h5 class="text-success fw-bold">₹199</h5>
					</div>
                    <div
							class="card-body d-flex justify-content-between align-items-center">

							<div>
								<button class="btn btn-success add-btn"
									onclick="addToCart(this)">Add</button>

								<div class="quantity-box d-none mt-2">
									<button class="btn btn-danger btn-sm"
										onclick="decreaseQty(this)">-</button>
									<span class="mx-3 qty">1</span>
									<button class="btn btn-success btn-sm"
										onclick="increaseQty(this)">+</button>
								</div>
							</div>

							<button class="btn btn-warning" onclick="goToOrder(this)">Order</button>

						</div>
                </div>
                </div>

                <div class="col">
                    <div class="card" style="width: 18rem;">
                    <img src="./images/Background/dn-7.png" class="card-img-top" alt="img 1">
                    <div class="card-body">
                        <h5 class="card-title">Tofu Stir Fry</h5>
                        <p class="card-text">Creamy Greek yogurt topped with crunchy, honey-toasted granola and a burst of fresh, antioxidant-rich blueberries. Perfectly balanced, combines silky, wholesome crunch.</p>
                    </div>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item">Calories 280 kcal</li>
                        <li class="list-group-item">Protein 12g</li>
                        <li class="list-group-item">Carbs 38g</li>
                        <li class="list-group-item">Fats 8g</li>
                    </ul>
                    <div class="card-body">
							<h5 class="text-success fw-bold">₹199</h5>
					</div>
                    <div
							class="card-body d-flex justify-content-between align-items-center">

							<div>
								<button class="btn btn-success add-btn"
									onclick="addToCart(this)">Add</button>

								<div class="quantity-box d-none mt-2">
									<button class="btn btn-danger btn-sm"
										onclick="decreaseQty(this)">-</button>
									<span class="mx-3 qty">1</span>
									<button class="btn btn-success btn-sm"
										onclick="increaseQty(this)">+</button>
								</div>
							</div>

							<button class="btn btn-warning" onclick="goToOrder(this)">Order</button>

						</div>
                </div>
                </div>

                <div class="col">
                    <div class="card" style="width: 18rem;">
                    <img src="./images/Background/dn-8.png" class="card-img-top" alt="img 1">
                    <div class="card-body">
                        <h5 class="card-title">Quinoa Chickpea Bowl</h5>
                        <p class="card-text">A refreshing and antioxidant-rich mix of fresh strawberries and blueberries served in a clean white bowl mixed with strawberry greek yogurt.</p>
                    </div>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item">Calories 85 kcal</li>
                        <li class="list-group-item">Protein 1.5g</li>
                        <li class="list-group-item">Carbs 20g</li>
                        <li class="list-group-item">Fats 0.5g</li>
                    </ul>
                    <div class="card-body">
							<h5 class="text-success fw-bold">₹199</h5>
					</div>
                    <div
							class="card-body d-flex justify-content-between align-items-center">

							<div>
								<button class="btn btn-success add-btn"
									onclick="addToCart(this)">Add</button>

								<div class="quantity-box d-none mt-2">
									<button class="btn btn-danger btn-sm"
										onclick="decreaseQty(this)">-</button>
									<span class="mx-3 qty">1</span>
									<button class="btn btn-success btn-sm"
										onclick="increaseQty(this)">+</button>
								</div>
							</div>

							<button class="btn btn-warning" onclick="goToOrder(this)">Order</button>

						</div>
                </div>
                </div>

                <div class="col">
                    <div class="card" style="width: 18rem;">
                    <img src="./images/Background/dn-9.png" class="card-img-top" alt="img 1">
                    <div class="card-body">
                        <h5 class="card-title">Moong Dal Chilla with Curd</h5>
                        <p class="card-text">A vibrant, antioxidant-packed blend of mixed berries topped with fresh fruit and creamy nut butter for the ultimate fuel the day.</p>
                    </div>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item">Calories 385 kcal</li>
                        <li class="list-group-item">Protein 12g</li>
                        <li class="list-group-item">Carbs 58g</li>
                        <li class="list-group-item">Fats 14g</li>
                    </ul>
                    <div class="card-body">
							<h5 class="text-success fw-bold">₹199</h5>
					</div>
                    <div
							class="card-body d-flex justify-content-between align-items-center">

							<div>
								<button class="btn btn-success add-btn"
									onclick="addToCart(this)">Add</button>

								<div class="quantity-box d-none mt-2">
									<button class="btn btn-danger btn-sm"
										onclick="decreaseQty(this)">-</button>
									<span class="mx-3 qty">1</span>
									<button class="btn btn-success btn-sm"
										onclick="increaseQty(this)">+</button>
								</div>
							</div>

							<button class="btn btn-warning" onclick="goToOrder(this)">Order</button>

						</div>
                </div>
                </div>
                
                <div class="col">
                    <div class="card" style="width: 18rem;">
                    <img src="./images/Background/dn-10.png" class="card-img-top" alt="img 1">
                    <div class="card-body">
                        <h5 class="card-title">Brown Rice with Grilled Chicken</h5>
                        <p class="card-text">A nostalgic and comforting classic featuring crisp, toasted grains submerged in a pool of chilled, creamy milk. A perfect balance of crunch for a satisfying start.</p>
                    </div>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item">Calories 220 kcal</li>
                        <li class="list-group-item">Protein 8g</li>
                        <li class="list-group-item">Carbs 38g</li>
                        <li class="list-group-item">Fats 4g</li>
                    </ul>
                    <div class="card-body">
							<h5 class="text-success fw-bold">₹199</h5>
					</div>
                    <div
							class="card-body d-flex justify-content-between align-items-center">

							<div>
								<button class="btn btn-success add-btn"
									onclick="addToCart(this)">Add</button>

								<div class="quantity-box d-none mt-2">
									<button class="btn btn-danger btn-sm"
										onclick="decreaseQty(this)">-</button>
									<span class="mx-3 qty">1</span>
									<button class="btn btn-success btn-sm"
										onclick="increaseQty(this)">+</button>
								</div>
							</div>

							<button class="btn btn-warning" onclick="goToOrder(this)">Order</button>

						</div>
                </div>
                </div>

                <div class="col">
                    <div class="card" style="width: 18rem;">
                    <img src="./images/Background/dn-11.png" class="card-img-top" alt="img 1">
                    <div class="card-body">
                        <h5 class="card-title">Clear Vegetable Soup with Chicken</h5>
                        <p class="card-text">A refreshing blend of chilled acai topped with crunchy granola, fresh banana slices, strawberries, and blueberries.</p>
                    </div>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item">Calories 420 kcal</li>
                        <li class="list-group-item">Protein 8g</li>
                        <li class="list-group-item">Carbs 75g</li>
                        <li class="list-group-item">Fats 12g</li>
                    </ul>
                    <div class="card-body">
							<h5 class="text-success fw-bold">₹199</h5>
					</div>
                    <div
							class="card-body d-flex justify-content-between align-items-center">

							<div>
								<button class="btn btn-success add-btn"
									onclick="addToCart(this)">Add</button>

								<div class="quantity-box d-none mt-2">
									<button class="btn btn-danger btn-sm"
										onclick="decreaseQty(this)">-</button>
									<span class="mx-3 qty">1</span>
									<button class="btn btn-success btn-sm"
										onclick="increaseQty(this)">+</button>
								</div>
							</div>

							<button class="btn btn-warning" onclick="goToOrder(this)">Order</button>

						</div>
                </div>
                </div>

                <div class="col">
                    <div class="card" style="width: 18rem;">
                    <img src="./images/Background/dn-12.png" class="card-img-top" alt="img 1">
                    <div class="card-body">
                        <h5 class="card-title">Greek Yogurt with Nuts and Seeds</h5>
                        <p class="card-text">A vibrant, antioxidant-rich blend of fresh berries, tropical fruits, and seeds served over a bed of baby spinach.</p>
                    </div>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item">Calories 320 kcal</li>
                        <li class="list-group-item">Protein 6g</li>
                        <li class="list-group-item">Carbs 58g</li>
                        <li class="list-group-item">Fats 9g</li>
                    </ul>
                    <div class="card-body">
							<h5 class="text-success fw-bold">₹199</h5>
					</div>
                    <div
							class="card-body d-flex justify-content-between align-items-center">

							<div>
								<button class="btn btn-success add-btn"
									onclick="addToCart(this)">Add</button>

								<div class="quantity-box d-none mt-2">
									<button class="btn btn-danger btn-sm"
										onclick="decreaseQty(this)">-</button>
									<span class="mx-3 qty">1</span>
									<button class="btn btn-success btn-sm"
										onclick="increaseQty(this)">+</button>
								</div>
							</div>

							<button class="btn btn-warning" onclick="goToOrder(this)">Order</button>

						</div>
                </div>
                </div>
            </div>
        </section>
    </main>
<jsp:include page="/components/footer.jsp" />

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>

<script src="js/script.js"></script>

</body>
</html>