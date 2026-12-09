<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{ $product->name }} | PETORA</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-[#f8f9f4] text-gray-800 p-6 max-w-4xl mx-auto">

    <!-- HEADER -->
    <header class="flex flex-col sm:flex-row justify-between items-center gap-4 border-b pb-5 mb-8">
        <div>
            <h1 class="text-3xl font-extrabold text-[#456b50]">
                PETORA
            </h1>
            <p class="text-sm text-gray-500">Product Details</p>
        </div>
        <div class="space-x-2">
            <a href="{{ route('products.edit', $product) }}"
               class="bg-[#e5efdf] text-[#456b50] px-4 py-2 rounded-full text-sm font-bold hover:bg-[#456b50] hover:text-white transition">
                Edit
            </a>
            <a href="{{ route('products.index') }}"
               class="bg-[#e5efdf] text-[#456b50] px-4 py-2 rounded-full text-sm font-bold hover:bg-[#456b50] hover:text-white transition">
                Back to Inventory
            </a>
        </div>
    </header>

    <!-- PRODUCT DETAIL -->
    <section class="space-y-6">
        <div class="grid md:grid-cols-2 gap-6 bg-white p-6 rounded-xl border shadow-sm">
            
            <!-- Image -->
            <div class="flex flex-col items-center">
                @if($product->image)
                    <img src="{{ asset('storage/' . $product->image) }}"
                         alt="{{ $product->name }}"
                         class="w-full max-w-md h-64 object-cover rounded-xl border">
                @else
                    <div class="w-full max-w-md h-64 bg-gray-100 rounded-xl border flex items-center justify-center">
                        <span class="text-gray-400 text-lg">No Image</span>
                    </div>
                @endif
                <p class="mt-2 text-sm text-gray-500">Product Image</p>
            </div>

            <!-- Details -->
            <div>
                <h2 class="text-2xl font-bold text-[#456b50] mb-2">{{ $product->name }}</h2>
                <p class="text-lg text-[#527b5d] font-semibold mb-4">₱{{ number_format($product->price, 2) }}</p>
                
                <div class="space-y-3 mb-6">
                    <div class="flex items-center gap-2">
                        <span class="text-sm font-bold text-[#456b50]">Category:</span>
                        <span class="text-gray-600">{{ $product->category->name }}</span>
                    </div>
                    <div class="flex items-center gap-2">
                        <span class="text-sm font-bold text-[#456b50]">Stock:</span>
                        <span class="text-gray-600 {{ $product->stock <= 0 ? 'text-red-500 font-bold' : '' }}">
                            {{ $product->stock }} {{ $product->stock <= 0 ? '(Out of Stock)' : '' }}
                        </span>
                    </div>
                </div>

                <div class="mb-6">
                    <h3 class="text-lg font-bold text-[#456b50] mb-2">Description</h3>
                    <p class="text-gray-700 leading-relaxed">{{ $product->description }}</p>
                </div>

                <div class="flex gap-3">
                    <form method="POST"
                          action="{{ route('products.destroy', $product) }}"
                          class="inline">
                        @csrf
                        @method('DELETE')
                        <button type="submit"
                                onclick="return confirm('Are you sure you want to delete this product?')"
                                class="bg-red-100 hover:bg-red-200 text-red-600 px-4 py-2 rounded-lg font-bold text-sm transition">
                            Delete Product
                        </button>
                    </form>
                    <a href="{{ route('products.index') }}"
                       class="bg-[#e5efdf] text-[#456b50] px-4 py-2 rounded-lg font-bold text-sm hover:bg-[#456b50] hover:text-white transition">
                        Back to List
                    </a>
                </div>
            </div>
        </div>
    </section>

    <!-- FOOTER -->
    <footer class="text-center border-t pt-5 text-sm text-gray-400 mt-8">
        © {{ date('Y') }} PETORA. All Rights Reserved.
    </footer>

</body>
</html>