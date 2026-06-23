using CatalogService as service from '../../srv/catalog-service';
annotate service.Books with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'title',
                Value : title,
            },
            {
                $Type : 'UI.DataField',
                Label : 'isbn',
                Value : isbn,
            },
            {
                $Type : 'UI.DataField',
                Label : 'pages',
                Value : pages,
            },
            {
                $Type : 'UI.DataField',
                Label : 'price',
                Value : price,
            },
            {
                $Type : 'UI.DataField',
                Label : 'publishedDate',
                Value : publishedDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'language',
                Value : language,
            },
            {
                $Type : 'UI.DataField',
                Label : 'edition',
                Value : edition,
            },
            {
                $Type : 'UI.DataField',
                Label : 'totalCopies',
                Value : totalCopies,
            },
            {
                $Type : 'UI.DataField',
                Label : 'availableCopies',
                Value : availableCopies,
            },
            {
                $Type : 'UI.DataField',
                Label : 'summary',
                Value : summary,
            },
            {
                $Type : 'UI.DataField',
                Label : 'genre_code',
                Value : genre_code,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Author Details',
            ID : 'AuthorDetails',
            Target : '@UI.FieldGroup#AuthorDetails',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Price Details',
            ID : 'PriceDetails',
            Target : '@UI.FieldGroup#PriceDetails',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Reviews',
            ID : 'Reviews',
            Target : '@UI.FieldGroup#Reviews',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'Title',
            Value : title,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Isbn',
            Value : isbn,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Pages',
            Value : pages,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Price',
            Value : price,
        },
        {
            $Type : 'UI.DataField',
            Label : 'PublishedDate',
            Value : publishedDate,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Available Copies',
            Value : availableCopies,
            Criticality : stockCriticality,
        },
        {
            $Type : 'UI.DataFieldForAnnotation',
            Label : 'Rating',
            Target : '@UI.DataPoint#BookRating',
        },
    ],
    UI.DataPoint #BookRating : {
    Value : rating,
    TargetValue : 5,
    Visualization : #Rating,
},
    UI.FieldGroup #AuthorDetails : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : author.firstName,
                Label : 'firstName',
            },
            {
                $Type : 'UI.DataField',
                Value : author.lastName,
                Label : 'lastName',
            },
            {
                $Type : 'UI.DataField',
                Value : author.nationality,
                Label : 'nationality',
            },
            {
                $Type : 'UI.DataField',
                Value : author.birthDate,
                Label : 'birthDate',
            },
            {
                $Type : 'UI.DataField',
                Value : author.email,
                Label : 'email',
            },
            {
                $Type : 'UI.DataField',
                Value : author.biography,
                Label : 'biography',
            },
        ],
    },
    UI.FieldGroup #PriceDetails : {
        $Type : 'UI.FieldGroupType',
        Data : [
        ],
    },
    UI.FieldGroup #Reviews : {
        $Type : 'UI.FieldGroupType',
        Data : [
        ],
    },
);

annotate service.Books with {
    author @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Authors',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : author_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'firstName',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'lastName',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'nationality',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'birthDate',
            },
        ],
    }
};

annotate service.Books with {
    genre @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Genres',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : genre_code,
                ValueListProperty : 'code',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'name',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'description',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'isActive',
            },
        ],
    }
};

