//
//  RecipeDetailView.swift
//  ChocolateLab
//
//  Created by Hizkia Gerald Garibaldi on 18/06/26.
//

import SwiftUI

struct RecipeDetailView: View {
    var recipeName: String
    var imageName: String
    
    
    var body: some View {
        
        ZStack(alignment: .bottom) {
            Color("Background").ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    
                    
                    Image(imageName)
                        .resizable()
                        .scaledToFill()
                        .frame(maxWidth: .infinity)
                        .frame(height: 300)
                        .clipped()
                    
                    
                    VStack(alignment: .leading, spacing: 25) {
                        
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text(recipeName)
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .foregroundColor(Color("Sephia Primary"))
                            
                            Rectangle()
                                .frame(height: 4)
                                .foregroundColor(Color("Sephia Primary").opacity(0.3))
                                .frame(width: 200)
                        }
                        .padding(.top, 20)
                        
                        
                        
                        
                        
                        VStack(alignment: .leading, spacing: 15) {
                            Text("Ingredients:")
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(Color("Sephia Primary"))
                            
                            StepView(stepNumber: "1", instruction: "Milk")
                            StepView(stepNumber: "2", instruction: "Cocoa Powder")
                            StepView(stepNumber: "3", instruction: "Egg Yolks")
                            StepView(stepNumber: "4", instruction: "Cornstarch")
                            StepView(stepNumber: "5", instruction: "Butter")
                            StepView(stepNumber: "6", instruction: "Vanilla")
                            
                            
                            
                            Text("Instructions")
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(Color("Sephia Primary"))
                            
                            
                            VStack(alignment: .leading, spacing: 18) {
                                StepView(stepNumber: "1", instruction: "Add 2 cups of whole milk plus the sugar, cocoa powder, and salt to a small saucepan. Whisk to combine.")
                                StepView(stepNumber: "2", instruction: "Whisk together the egg yolks, cornstarch, and ¼ cup of milk in a large bowl for tempering")
                                StepView(stepNumber: "3", instruction: "Once the milk mixture on the stove is hot, slowly whisk about a cup of it into the egg mixture.")
                                StepView(stepNumber: "4", instruction: "Place over medium heat once again and cook until the pudding mixture bubbles. Stir constantly during this time. You will need about 3 minutes to cook it.")
                                StepView(stepNumber: "5", instruction: "Remove from the heat and add the cubed butter and vanilla extract.")
                                StepView(stepNumber: "6", instruction: "Spoon all the chocolate pudding into a bowl and press plastic wrap to the surface of the pudding to prevent a skin from forming.")
                                StepView(stepNumber: "7", instruction: "Refrigerate for about 3 hours until chilled, then give it a good stir.")
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    
                    Spacer().frame(height: 120)
                }
            }
            .ignoresSafeArea(edges: .top)
            
            
            Button(action: {
                print("Recipe Saved!")
            }) {
                Text("Save Recipe")
                    .font(.headline)
                    .foregroundColor(Color("Background"))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color("Sephia Primary"))
                    .clipShape(Capsule())
                    
                    .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 5)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 10)
        }
        
        .toolbar(.hidden, for: .tabBar)
    }
}


struct StepView: View {
    var stepNumber: String
    var instruction: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 15) {
            
            
            Text(stepNumber)
                .font(.headline)
                .foregroundColor(Color("Background"))
                .frame(width: 28, height: 28)
                .background(Color("Sephia Primary"))
                .clipShape(Circle())
            
            
            Text(instruction)
                .font(.body)
                .foregroundColor(.black)
                .lineSpacing(4)
        }
    }
}

#Preview {
    
    NavigationStack {
        RecipeDetailView(recipeName: "Cookies", imageName: "Cookies")
    }
}
