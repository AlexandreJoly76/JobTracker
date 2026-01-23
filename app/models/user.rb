class User < ApplicationRecord
  # 👇 C'est ça qui active l'authentification
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :jobs, dependent: :destroy
end
