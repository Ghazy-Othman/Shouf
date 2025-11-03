<?php

namespace App\Observers;

use App\Models\Tag;

class TagObserver
{
    //
    public function creating(Tag $tag)
    {
        $tag->slug = str($tag->name)->slug();
    }

    //
    public function updating(Tag $tag)
    {
        $tag->slug = str($tag->name)->slug();
    }
}
