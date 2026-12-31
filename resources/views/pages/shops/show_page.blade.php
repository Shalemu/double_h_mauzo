@extends('main')

@section('title', 'Shop: ' . ($shop->name ?? 'Shop'))

@section('content')
    @include('pages.shops.show')
@endsection
