import dash
from dash import dcc, html,Input,Output
import plotly.express as px
from data_loader import load_data

# dcc--> dash core components  --> dropdown, graph, slider, input box
# html--> dash html components
# Input,Output-->used to connect interactivity between Input and Output components


# Load the data
df = load_data()
avaliable_countries = sorted(df['Country'].unique())


# Start the Dash app
app = dash.Dash(__name__)
app.title = "Retail Dashboard"


# Layout of the app
app.layout = html.Div([
    html.H1(" Online Retail Dashboard",),

    html.Label("Select Country:"),
    dcc.Dropdown(id='country-dropdown',
                 options=[{'label': c, 'value': c} for c in avaliable_countries],
                 value='United Kingdom',
                 style={'width': '300px'}
    ),
    dcc.Graph(id='line-chart'),
    dcc.Graph(id='bar-chart')
])


# Callbacks
@app.callback(
    [Output('line-chart', 'figure'),    
     Output('bar-chart', 'figure')],
    [Input('country-dropdown', 'value')]
)

# plot 1 and plot 2, should be based on selected country
# plot 1--> Line chart for monthly revenue
# plot 2--> Bar chart for top 5 revanue months

def update_chart(selected_country):
    filtered_df = df[df['Country'] == selected_country]
    #line chart for monthly revenue
    monthly_revenue = filtered_df.groupby('Month')['Revanue'].sum().reset_index
    line_fig = px.line(monthly_revenue, x='Month', y='Revanue',
                    title=f'Monthly Revenue for {selected_country}',
                    markers=True)
    line_fig.update_layout(xasis_tickangle=-45)
   
   # bar chart for top 5 revanue months
    top_months = monthly_revenue.sort_values(by='Revanue', ascending=False).head(5)
    bar_fig = px.bar(top_months, x='Month', y='Revanue',
                    title=f'Top 5 Revenue Months in {selected_country}',
                    text='Revanue')
    
    return line_fig, bar_fig


if __name__ == '__main__':
    app.run(debug=True)