export interface Order {
  id: number;
  customer_name: string;
  total_amount: number;
  status: 'pending' | 'paid' | 'shipped';
  created_at: string;
}

export interface CreateOrderInput {
  customer_name: string;
  total_amount: number;
  status: 'pending' | 'paid' | 'shipped';
}
