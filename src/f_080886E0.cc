#include "prelude.h"
#include <new>
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

struct __attribute__((packed)) Food {
 Food(u32);int GetId()const;u16 GetIconId()const;u8 id;i8 stamina_bonus,fatigue_bonus;
};
struct FoodStack:Food {
 FoodStack();FoodStack(Food,u32);Food GetFood()const;bool IsEmpty()const;u32 GetAmount()const;void AddAmount(u32);void SubtractAmount(u32);u8 amount;
};
struct RucksackItem {
 enum Kind{KIND_FOOD,KIND_ARTICLE};struct __attribute__((packed)) Inner{u8 item_id;i8 stamina_bonus,fatigue_bonus;};
 RucksackItem();RucksackItem(Food);bool IsEmpty()const;Kind GetKind()const;Food GetFood()const;bool IsWrapped()const;
 Kind kind:1;bool wrapped:1;Inner inner;
};
struct Pair88{const void*tiles;u32 palette;};struct Visual88{u32 key;Pair88 p;};
typedef struct { u8 v; } __attribute__((packed)) RetB;
typedef union { u32 w; RetB b; } ResU;
#define F88(p,t,o) (*(t*)((u8*)(p)+(o)))
extern "C"{
 u16 func_0800DCC0(const Food*);void func_0800DF14(FoodStack*,u32);FoodStack func_0800DE48();
 bool func_0800F04C(const RucksackItem*);RucksackItem::Kind func_0800F07C(const RucksackItem*);Food func_0800F084(const RucksackItem*);bool func_0800F0FC(const RucksackItem*);
 FoodStack*func_0800B7EC(void*,i32);RucksackItem*func_0800FCBC(void*,i32);
 bool func_0800F170(void*);i32 func_0800F1E4(void*);RucksackItem func_0800F274(void*);void func_0800F370(void*);
 i32 func_080CE864(void*);i32 func_080CD994(void*,i32,i32);u8 func_080881C8(void*,i32,i32);
 Visual88*func_080CAAF8(void*,i32);void func_080CAE4C(void*,i32,Pair88,u32);
 void func_080CAB14(void*,i32,const void*,u16,u32);void func_080CBF38(void*,i32,const void*,u16,u32);
 void func_080CB270(void*,i32);void func_080CC5FC(void*,i32);void func_080CC558(void*,i32,u32);void func_080CB8C4(void*);
 void func_08050B54(void*,const void*,i32,i32);
}
#define ICONS ((const void*)0x083ED9FC)
#define PAGE(self) F88(F88(self,void*,0x94),i32,0xBC)
static inline RucksackItem*ItemAt88(void*self,i32 slot){void*bag=F88(self,void*,0x100);return func_0800FCBC(bag,func_080CD994(self,slot,0));}
static inline RucksackItem*ItemAtP88(void**bagp,void*self,i32 slot){void*bag=*bagp;return func_0800FCBC(bag,func_080CD994(self,slot,0));}
static inline void ClearBag88(void*self,i32 slot){void*v=F88(self,void*,0x78);func_080CB270(v,func_080CD994(self,slot,0));}
static inline void ClearStore88(void*self,i32 slot){void*v=F88(self,void*,0x7C);func_080CC5FC(v,func_080CD994(self,slot,0));}
#define Clear88(P) (*(P)=func_0800DE48())
static inline Visual88 Vis88(void*self,i32 slot){void*v=F88(self,void*,0x78);return *func_080CAAF8(v,func_080CD994(self,slot,0));}
extern "C" RetB func_080886E0(void*self,i32 from,i32 to){
 ResU result;(void)&result;
 result.w=1;
 if(to==0){
  result.w=func_080881C8(self,from,func_080CE864(F88(self,void*,0x90)));
 }else if(from==0){
  if(to<=8){
   do{func_080881C8(self,to,0);}while(0);
  }else if(func_0800F170(F88(self,void*,0xFC))){
   func_080881C8(self,to,PAGE(self));
  }else if(func_0800F1E4(F88(self,void*,0xFC))!=0){
   result.w=0;
  }else{
   RucksackItem held=func_0800F274(F88(self,void*,0xFC));
   Food food=func_0800F084(&held);
   i32 dest=func_080CD994(self,to,PAGE(self));
   FoodStack stack=*func_0800B7EC(F88(self,void*,0x104),dest);
   if(stack.IsEmpty()){
    if(!func_0800F0FC(&held)){
     func_0800F370(F88(self,void*,0xFC));
     *func_0800B7EC(F88(self,void*,0x104),dest)=FoodStack(func_0800F084(&held),1);
     func_080CB8C4(F88(self,void*,0x78));
     {void*view=F88(self,void*,0x7C);i32 i=func_080CD994(self,to,0);func_080CBF38(view,i,ICONS,func_0800DCC0(&food),1);}
    }else{
     func_08050B54((u8*)self+0x80,(void*)0x080FF9B4,0,0);
     F88(self,u32,0x108)=result.w;
     result.w=0;
    }
   }else{
    bool different=food.GetId()!=stack.GetFood().GetId();
    if(different){
     if(stack.GetAmount()==1){
      result.w=func_080881C8(self,to,PAGE(self));
     }else{
      result.w=0;
     }
    }else if(stack.GetAmount()==99){
     result.w=0;
    }else if(!func_0800F0FC(&held)){
     func_0800F370(F88(self,void*,0xFC));
     func_0800B7EC(F88(self,void*,0x104),dest)->AddAmount(1);
     func_080CB8C4(F88(self,void*,0x78));
     {void*view=F88(self,void*,0x7C);i32 i=func_080CD994(self,to,0);func_080CC558(view,i,func_0800B7EC(F88(self,void*,0x104),dest)->GetAmount());}
    }else{
     func_08050B54((u8*)self+0x80,(void*)0x080FF9B4,0,0);
     F88(self,u32,0x108)=result.w;
     result.w=0;
    }
   }
  }
 }else if(from<=8){
  if(to<=8){
   Visual88 a=Vis88(self,from);
   Visual88 b=Vis88(self,to);
   RucksackItem first=*ItemAt88(self,from);
   RucksackItem second=*ItemAt88(self,to);
   if(func_0800F04C(&first)&&func_0800F04C(&second)){
   }else if(func_0800F04C(&first)){
    *ItemAt88(self,from)=second;
    *ItemAt88(self,to)=RucksackItem();
    {void*view=F88(self,void*,0x78);func_080CAE4C(view,func_080CD994(self,from,0),b.p,1);}
    ClearBag88(self,to);
   }else if(func_0800F04C(&second)){
    *ItemAt88(self,from)=RucksackItem();
    *ItemAt88(self,to)=first;
    ClearBag88(self,from);
    {void*view=F88(self,void*,0x78);func_080CAE4C(view,func_080CD994(self,to,0),a.p,1);}
   }else{
    *ItemAt88(self,from)=second;
    *ItemAt88(self,to)=first;
    {void*view=F88(self,void*,0x78);func_080CAE4C(view,func_080CD994(self,from,0),b.p,1);}
    {void*view=F88(self,void*,0x78);func_080CAE4C(view,func_080CD994(self,to,0),a.p,1);}
   }
  }else{
   void**bagp=(void**)((u8*)self+0x100);RucksackItem item=*ItemAtP88(bagp,self,from);
   i32 dest=func_080CD994(self,to,PAGE(self));
   void**stackp;FoodStack stack=*func_0800B7EC(*(stackp=(void**)((u8*)self+0x104)),dest);
   if(func_0800F04C(&item)){
    if(stack.IsEmpty()){
    }else{
     Food food=stack.GetFood();
     *ItemAtP88(bagp,self,from)=RucksackItem(food);
     func_0800DF14(func_0800B7EC(*stackp,dest),1);
     {void*view=F88(self,void*,0x78);i32 i=func_080CD994(self,from,0);func_080CAB14(view,i,ICONS,func_0800DCC0(&food),1);}
     if(func_0800B7EC(*stackp,dest)->IsEmpty()){
      ClearStore88(self,to);
     }else{
      {void*view=F88(self,void*,0x7C);i32 i=func_080CD994(self,to,0);func_080CC558(view,i,func_0800B7EC(*stackp,dest)->GetAmount());}
     }
    }
   }else if(stack.IsEmpty()){
    if(func_0800F07C(&item)!=RucksackItem::KIND_FOOD){
     result.w=0;
    }else{
     if(func_0800F0FC(&item)){
      func_08050B54((u8*)self+0x80,(void*)0x080FF9B4,0,0);
      F88(self,u32,0x108)=result.w;
      result.w=0;
     }else{
      Food food=func_0800F084(&item);
      *func_0800B7EC(*stackp,dest)=FoodStack(food,1);
      *ItemAtP88(bagp,self,from)=RucksackItem();
      ClearBag88(self,from);
      {void*view=F88(self,void*,0x7C);i32 i=func_080CD994(self,to,0);func_080CBF38(view,i,ICONS,func_0800DCC0(&food),1);}
     }
    }
   }else{
    if(func_0800F07C(&item)!=RucksackItem::KIND_FOOD){
     result.w=0;
    }else{
     Food food=func_0800F084(&item);
     Food other=stack.GetFood();
     u32 count;
     if(food.GetId()!=other.GetId()&&stack.GetAmount()!=1){
      result.w=0;
     }else if(food.GetId()!=other.GetId()&&(count=stack.GetAmount())==1){
      if(func_0800F0FC(&item)){
       func_08050B54((u8*)self+0x80,(void*)0x080FF9B4,0,0);
       F88(self,u32,0x108)=count;
       result.w=0;
      }else{
       *func_0800B7EC(F88(self,void*,0x104),dest)=FoodStack(food,1);
       *ItemAt88(self,from)=RucksackItem(other);
       {void*view=F88(self,void*,0x78);i32 i=func_080CD994(self,from,0);func_080CAB14(view,i,ICONS,func_0800DCC0(&other),count);}
       {void*view=F88(self,void*,0x7C);i32 i=func_080CD994(self,to,0);func_080CBF38(view,i,ICONS,func_0800DCC0(&food),count);}
      }
     }else{
      if(stack.GetAmount()==99){
       result.w=0;
      }else if(func_0800F0FC(&item)){
       func_08050B54((u8*)self+0x80,(void*)0x080FF9B4,0,0);
       F88(self,u32,0x108)=1;
       result.w=0;
      }else{
       func_0800B7EC(F88(self,void*,0x104),dest)->AddAmount(1);
       *ItemAt88(self,from)=RucksackItem();
       ClearBag88(self,from);
       {void*view=F88(self,void*,0x7C);i32 i=func_080CD994(self,to,0);func_080CC558(view,i,func_0800B7EC(F88(self,void*,0x104),dest)->GetAmount());}
      }
     }
    }
   }
  }
 }else{
  i32 source=func_080CD994(self,from,func_080CE864(F88(self,void*,0x90)));
  if(to<=8){
   void**stackp=(void**)((u8*)self+0x104);FoodStack stack=*func_0800B7EC(*stackp,source);
   void**bagp;RucksackItem item=*ItemAtP88(bagp=(void**)((u8*)self+0x100),self,to);
   if(stack.IsEmpty()&&func_0800F04C(&item)){
   }else if(func_0800F04C(&item)){
    *ItemAtP88(bagp,self,to)=RucksackItem(stack.GetFood());
    func_0800DF14(func_0800B7EC(*stackp,source),1);
    {void*view=F88(self,void*,0x78);i32 i=func_080CD994(self,to,0);{Food f=stack.GetFood();func_080CAB14(view,i,ICONS,func_0800DCC0(&f),1);}}
    if(func_080CE864(F88(self,void*,0x90))==PAGE(self)){
     if(func_0800B7EC(*stackp,source)->IsEmpty()){
      ClearStore88(self,from);
     }else{
      {void*view=F88(self,void*,0x7C);i32 i=func_080CD994(self,from,0);func_080CC558(view,i,func_0800B7EC(*stackp,source)->GetAmount());}
     }
    }
   }else if(stack.IsEmpty()){
    if(func_0800F07C(&item)==RucksackItem::KIND_FOOD){
     if(func_0800F0FC(&item)){
      func_08050B54((u8*)self+0x80,(void*)0x080FF9B4,0,0);
      F88(self,u32,0x108)=result.w;
      result.w=0;
     }else{
      *ItemAtP88(bagp,self,to)=RucksackItem();
      *func_0800B7EC(*stackp,source)=FoodStack(func_0800F084(&item),1);
      ClearBag88(self,to);
      if(func_080CE864(F88(self,void*,0x90))==PAGE(self)){
       {void*view=F88(self,void*,0x7C);i32 i=func_080CD994(self,from,0);Food f=func_0800F084(&item);
       func_080CBF38(view,i,ICONS,func_0800DCC0(&f),1);}
      }
     }
    }else{
     result.w=0;
    }
   }else{
    if(func_0800F07C(&item)!=RucksackItem::KIND_FOOD){
     result.w=0;
    }else{
     Food food=func_0800F084(&item);
     Food other=stack.GetFood();
     u32 count;
     if(other.GetId()!=food.GetId()&&stack.GetAmount()!=1){
      result.w=0;
     }else if(other.GetId()==food.GetId()){
     }else if((count=stack.GetAmount())!=1){
     }else if(func_0800F0FC(&item)){
      func_08050B54((u8*)self+0x80,(void*)0x080FF9B4,0,0);
      F88(self,u32,0x108)=count;
      result.w=0;
     }else{
      *func_0800B7EC(F88(self,void*,0x104),source)=FoodStack(food,1);
      *ItemAt88(self,to)=RucksackItem(other);
      {void*view=F88(self,void*,0x78);i32 i=func_080CD994(self,to,0);func_080CAB14(view,i,ICONS,func_0800DCC0(&other),count);}
      if(func_080CE864(F88(self,void*,0x90))==PAGE(self)){
       {void*view=F88(self,void*,0x7C);i32 i=func_080CD994(self,from,0);func_080CBF38(view,i,ICONS,func_0800DCC0(&food),count);}
      }
     }
    }
   }
  }else{
   void**pagep=(void**)((u8*)self+0x94);i32 dest2=func_080CD994(self,to,F88(*pagep,i32,0xBC));
   void**stackp=(void**)((u8*)self+0x104);
   FoodStack a=*func_0800B7EC(*stackp,source);
   FoodStack b=*func_0800B7EC(*stackp,dest2);
   if(a.IsEmpty()&&b.IsEmpty()){
   }else if(a.IsEmpty()){
    *func_0800B7EC(*stackp,source)=b;
    Clear88(func_0800B7EC(*stackp,dest2));
    ClearStore88(self,to);
    if(func_080CE864(F88(self,void*,0x90))==F88(*pagep,i32,0xBC)){
     {void*view=F88(self,void*,0x7C);i32 i=func_080CD994(self,from,0);Food f=b.GetFood();u16 icon=func_0800DCC0(&f);
     func_080CBF38(view,i,ICONS,icon,b.GetAmount());}
    }
   }else if(b.IsEmpty()){
    Clear88(func_0800B7EC(*stackp,source));
    *func_0800B7EC(*stackp,dest2)=a;
    {void*view=F88(self,void*,0x7C);i32 i=func_080CD994(self,to,0);Food f=a.GetFood();u16 icon=func_0800DCC0(&f);
    func_080CBF38(view,i,ICONS,icon,a.GetAmount());}
    if(func_080CE864(F88(self,void*,0x90))==F88(*pagep,i32,0xBC)){
     ClearStore88(self,from);
    }
   }else{
    Food fa=a.GetFood();int id=fa.GetId();Food fb=b.GetFood();bool same=id==fb.GetId();
    if(same){
     u32 room=99-b.GetAmount();
     if(room>=a.GetAmount()){
      Clear88(func_0800B7EC(*stackp,source));
      func_0800B7EC(*stackp,dest2)->AddAmount(a.GetAmount());
      {void*view=F88(self,void*,0x7C);i32 i=func_080CD994(self,to,0);func_080CC558(view,i,func_0800B7EC(*stackp,dest2)->GetAmount());}
      if(func_080CE864(F88(self,void*,0x90))==F88(*pagep,i32,0xBC)){
       ClearStore88(self,from);
      }
     }else{
      func_0800DF14(func_0800B7EC(*stackp,source),99-b.GetAmount());
      func_0800B7EC(*stackp,dest2)->AddAmount(99-b.GetAmount());
      {void*view=F88(self,void*,0x7C);i32 i=func_080CD994(self,to,0);func_080CC558(view,i,func_0800B7EC(*stackp,dest2)->GetAmount());}
      if(func_080CE864(F88(self,void*,0x90))==F88(*pagep,i32,0xBC)){
       {void*view=F88(self,void*,0x7C);i32 i=func_080CD994(self,from,0);func_080CC558(view,i,func_0800B7EC(*stackp,source)->GetAmount());}
      }
     }
    }else{
     *func_0800B7EC(*stackp,source)=b;
     *func_0800B7EC(*stackp,dest2)=a;
     {void*view=F88(self,void*,0x7C);i32 i=func_080CD994(self,to,0);Food f=a.GetFood();u16 icon=func_0800DCC0(&f);
     func_080CBF38(view,i,ICONS,icon,a.GetAmount());}
     if(func_080CE864(F88(self,void*,0x90))==F88(*pagep,i32,0xBC)){
      {void*view=F88(self,void*,0x7C);i32 i=func_080CD994(self,from,0);Food f=b.GetFood();u16 icon=func_0800DCC0(&f);
      func_080CBF38(view,i,ICONS,icon,b.GetAmount());}
     }
    }
   }
  }
 }
 return result.b;
}
