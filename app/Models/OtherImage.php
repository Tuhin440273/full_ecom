<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use function Illuminate\Support\random;

class OtherImage extends Model
{
    public static $otherImage, $otherImages, $image, $imageName, $extension, $directory, $imageUrl;

    public static function newOtherImage($images, $id)
    {
        foreach ($images as $image)
        {
            self::$extension    = $image->getClientOriginalExtension();
            self::$imageName    = rand(1000000, 500000).'.'.self::$extension; //32423423.png
            self::$directory    = 'upload/product-other-images/';
            $image->move(self::$directory, self::$imageName);
            self::$imageUrl     = self::$directory.self::$imageName;

            self::$otherImage               = new OtherImage();
            self::$otherImage->product_id   = $id;
            self::$otherImage->image        = self::$imageUrl;
            self::$otherImage->save();
        }
    }

    public static function updateOtherImage($images, $id)
    {
        self::deleteOtherImage($id);
        self::newOtherImage($images, $id);
    }

    public static function deleteOtherImage($productId)
    {
        self::$otherImages = OtherImage::where('product_id', $productId)->get();
        foreach (self::$otherImages as $otherImage)
        {
            // image delete from folder
            if (file_exists($otherImage->image))
            {
                unlink($otherImage->image);
            }

            // image delete from database
            $otherImage->delete();
        }
    }
}
