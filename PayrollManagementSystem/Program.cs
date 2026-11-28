using PayrollManagementSystem.RepositoryLayer.IRepository;
using PayrollManagementSystem.RepositoryLayer.Repository;
using PayrollManagementSystem.ServiceLayer.IService;
using PayrollManagementSystem.ServiceLayer.Service;

var builder = WebApplication.CreateBuilder(args);

// Add services to the container.

builder.Services.AddControllers();
// Learn more about configuring Swagger/OpenAPI at https://aka.ms/aspnetcore/swashbuckle
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();


// CORS Configuration
//builder.Services.AddCors(options =>
//{
//    options.AddPolicy("AllowFrontend", policy =>
//    {
//        policy
//            .WithOrigins("https://localhost:7200")
//            .AllowAnyHeader()
//            .AllowAnyMethod();
//    });
//});

builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowAll", policy =>
    {
        policy
            .AllowAnyOrigin()
            .AllowAnyHeader()
            .AllowAnyMethod();
    });
});




// Register DapperServices as Service
builder.Services.AddScoped<IDapperServices, DapperServices>();
builder.Services.AddScoped<IEmployeeServices, EmployeeServices>();
builder.Services.AddScoped<IPayrollServices, PayrollServices>();
//builder.Services.AddSingleton<IDapperServices, DapperServices>();


var app = builder.Build();

// Configure the HTTP request pipeline.
if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.UseHttpsRedirection();

// CORS middleware
//app.UseCors("AllowFrontend");
app.UseCors("AllowAll");

app.UseAuthorization();

app.MapControllers();

app.Run();
