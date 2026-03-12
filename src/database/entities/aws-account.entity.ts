import { Entity, PrimaryGeneratedColumn, Column, OneToMany } from 'typeorm';
import { DailyCost } from './daily-cost.entity';

@Entity('aws_accounts')
export class AwsAccount {
  @PrimaryGeneratedColumn()
  id: number;

  @Column({ name: 'account_id', type: 'varchar', length: 12, unique: true })
  accountId: string;

  @Column({ name: 'account_name', type: 'varchar', length: 255 })
  accountName: string;

  @Column({ name: 'customer_name', type: 'varchar', length: 255 })
  customerName: string;

  @OneToMany(() => DailyCost, (dc) => dc.awsAccount)
  dailyCosts: DailyCost[];
}
