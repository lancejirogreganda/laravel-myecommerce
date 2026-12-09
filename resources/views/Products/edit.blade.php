<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Product | PETORA</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-[#f8f9f4] text-gray-800 p-6 max-w-4xl mx-auto">

    <!-- HEADER -->
    <header class="flex flex-col sm:flex-row justify-between items-center gap-4 border-b pb-5 mb-8">
        <div>
            <h1 class="text-3xl font-extrabold text-[#456b50]">
                PETORA
            </h1>
            <p class="text-sm text-gray-500">Edit Product</p>
        </div>
        <a href="{{ route('products.index') }}" class="bg-[#e5efdf] text-[#456b50] px-4 py-2 rounded-full text-sm font-bold hover:bg-[#456b50] hover:text-white transition">
            Back to Inventory
        </a>
    </header>

    @if($errors->any())
        <div class="p-3 rounded-lg bg-red-100 text-red-800 text-sm font-bold mb-6">
            @foreach($errors->all() as $error)
                {{ $error }}<br>
            @endforeach
        </div>
    @endif

    <!-- UPDATE PRODUCT -->
    <section class="space-y-4">
        <div>
            <h2 class="text-xl font-bold text-[#456b50]">Edit Product</h2>
            <p class="text-sm text-gray-500">Update product details and replace image if needed.</p>
        </div>

        <form method="POST"
              action="{{ route('products.update', $product) }}"
              enctype="multipart/form-data"
              class="bg-white p-6 rounded-xl border shadow-sm grid sm:grid-cols-2 gap-4">

            @csrf
            @method('PUT')

            <div class="sm:col-span-2">
                <input type="text" name="name"
                       placeholder="Product Name"
                       required
                       value="{{ old('name', $product->name) }}"
                       class="border rounded-lg px-3 py-3 text-sm w-full focus:outline-none focus:ring-2 focus:ring-green-300">
                @error('name') <p class="text-red-500 text-xs mt-1">{{ $message }}</p> @enderror
            </div>

            <div class="sm:col-span-2">
                <select name="category_id" required
                        class="border rounded-lg px-3 py-3 text-sm focus:outline-none focus:ring-2 focus:ring-green-300 w-full">
                    <option value="">Select Category</option>
                    @foreach($categories as $category)
                        <option value="{{ $category->id }}" {{ old('category_id', $product->category_id) == $category->id ? 'selected' : '' }}>
                            {{ $category->name }}
                        </option>
                    @endforeach
                </select>
                @error('category_id') <p class="text-red-500 text-xs mt-1">{{ $message }}</p> @enderror
            </div>

            <div>
                <input type="number" step="0.01" name="price"
                       placeholder="Price (₱)"
                       required
                       value="{{ old('price', $product->price) }}"
                       class="border rounded-lg px-3 py-3 text-sm w-full focus:outline-none focus:ring-2 focus:ring-green-300">
                @error('price') <p class="text-red-500 text-xs mt-1">{{ $message }}</p> @enderror
            </div>

            <div>
                <input type="number" name="stock"
                       placeholder="Stock Quantity"
                       required
                       value="{{ old('stock', $product->stock) }}"
                       class="border rounded-lg px-3 py-3 text-sm w-full focus:outline-none focus:ring-2 focus:ring-green-300">
                @error('stock') <p class="text-red-500 text-xs mt-1">{{ $message }}</p> @enderror
            </div>

            <div class="sm:col-span-2">
                <label class="block text-sm font-medium mb-2 text-gray-600">Current Image</label>
                @if($product->image)
                    <img src="{{ asset('storage/' . $product->image) }}"
                         class="w-24 h-24 object-cover rounded-lg border mb-2">
                @else
                    <p class="text-sm text-gray-500 mb-2">No image uploaded yet.</p>
                @endif
                <input type="file" name="image"
                       accept="image/*"
                       class="border rounded-lg px-3 py-3 text-sm w-full">
                <p class="text-xs text-gray-400 mt-1">Leave blank to keep current image.</p>
                @error('image') <p class="text-red-500 text-xs mt-1">{{ $message }}</p> @enderror
            </div>

            <div class="sm:col-span-2">
                <textarea name="description"
                          placeholder="Product Description"
                          required
                          rows="4">{{ old('description', $product->description) }}</textarea>
                @error('description') <p class="text-red-500 text-xs mt-1">{{ $message }}</p> @enderror
            </div>

            <button type="submit"
                    class="bg-[#527b5d] hover:bg-[#3e6549] text-white py-3 rounded-lg font-bold text-sm sm:col-span-2 transition w-full">
                Save Changes
            </button>

        </form>
    </section>

    <!-- FOOTER -->
    <footer class="text-center border-t pt-5 text-sm text-gray-400 mt-8">
        © {{ date('Y') }} PETORA. All Rights Reserved.
    </footer>

</body>
</html>