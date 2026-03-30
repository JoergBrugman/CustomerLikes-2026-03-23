namespace GetUseAcademy.CustomerLikes.Books.Book;
using GetUseAcademy.Bookstore.Books.Book;
using GetUseAcademy.Bookstore.Books.Interfaces;
using GetUseAcademy.CustomerLikes.Books.Interfaces;

enumextension 50200 "BSCL Book Type" extends "BSB Book Type"
{
    value(50200; eBook)
    {
        Caption = 'E-Book';
        Implementation = "BSB Book Type Process" = "BSCL Book Type eBook Impl.";
    }
}