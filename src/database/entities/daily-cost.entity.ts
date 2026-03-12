import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  ManyToOne,
  JoinColumn,
  Index,
  Unique,
} from 'typeorm';
import { AwsAccount } from './aws-account.entity';

@Entity('daily_costs')
@Unique(['awsAccount', 'date', 'service'])
@Index('idx_daily_costs_account_date', ['awsAccount', 'date'])
@Index('idx_daily_costs_account_service_date', [
  'awsAccount',
  'service',
  'date',
])
export class DailyCost {
  @PrimaryGeneratedColumn()
  id: number;

  @ManyToOne(() => AwsAccount, (account) => account.dailyCosts)
  @JoinColumn({ name: 'aws_account_id' })
  awsAccount: AwsAccount;

  @Column({ name: 'aws_account_id' })
  awsAccountId: number;

  @Column({ type: 'date' })
  date: Date;

  @Column({ type: 'varchar', length: 255 })
  service: string;

  @Column({ type: 'numeric', precision: 12, scale: 2 })
  cost: number;
}
