namespace GetUseAcademy.CustomerLikes.Books.Book;
using GetUseAcademy.Bookstore.Books.Book;

pageextension 50200 "BSCL Book FactBox" extends "BSB Book FactBox"
{
    layout
    {
        addlast(Content)
        {
            field("BSCL No. of Customer Likes"; Rec."BSCL No. of Customer Likes")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the No. of Customer Likes field.', Comment = '%';
            }
            //TODO No. of Customer Likes wird bei der Änderung eines Busch nich richtig in der FactBox aktualisiert
        }
    }
}