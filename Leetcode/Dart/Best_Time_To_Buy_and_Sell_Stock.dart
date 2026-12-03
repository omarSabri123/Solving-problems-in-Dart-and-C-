int  maxProfit(List<int>prices){
      int min = prices[0];//7
      int Profit = 0 ;
      int Profitcurr = 0 ;
      for(int i =0 ; i <prices.length - 1;i++){
          if(prices[i] < min){
                min = prices[i];//4
          }
          Profitcurr =  prices[i+1] - min ;//-1
          if(Profitcurr > Profit)Profit = Profitcurr ;//0
      }
      return Profit ;
}
void main(){
      List<int>prices  = [7,6,4,3,1];
      print(maxProfit(prices));
}