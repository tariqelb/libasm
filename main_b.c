#include <stdio.h>
#include <unistd.h>
#include <string.h>
#include <stdlib.h>
#include <sys/errno.h>
#include <fcntl.h>

typedef struct	s_list
{
	void		*content;
	struct s_list	*next;

}		t_list;

int	ft_strlen(char *str);
void	ft_putchar(char c);
void	ft_putstr(char	*str);
char	*ft_strcpy(char *dest, char *src);
int	ft_strcmp(const char *s1, const char *s2);
char	*ft_putnbr(int nbr);
char	*ft_strdup(char *s1);
size_t	ft_write(int fd, const void *buff, size_t nbytes);
size_t	ft_read(int fd, void *buff, size_t nbytes);

void	ft_list_push_front(t_list **lst, t_list *new);
void	ft_list_remove_if(t_list **lst, int (*check)(void *), void (*del)(void *));
int	ft_list_size(t_list *lst);


t_list	*ft_lstnew(void *content)
{
	t_list	*list;

	list = NULL;
	list = (t_list *) malloc(sizeof(t_list));
	if (list == NULL)
		return (NULL);
	list->content = content;
	list->next = NULL;
	return (list);
}

int	check(void *data)
{
	int *cnt = (int *) data;
	if (*cnt < 15)
		return (1);
	return (0);
}

void	del(void *data)
{
	int *cnt = (int *) data;
	printf("Data : %d\n", *cnt);
	return;
}




int	main(void)
{
	//-------------------------------------------------
	printf("Start list test : ----------------\n\n");
	int a = 10;
	int b = 20;
	int c = 30;
	
	t_list *list = NULL;

	ft_list_push_front(&list, ft_lstnew(&a));
	ft_list_push_front(&list, ft_lstnew(&b));
	ft_list_push_front(&list, ft_lstnew(&c));

	printf("-----\n");
	
	printf("List size list: [%d]\n", ft_list_size(list));
	
	printf("-----\n");
	
	ft_list_remove_if(&list, &check, &del);
	
	printf("-----\n");
	
	printf("List size list: [%d]\n", ft_list_size(list));
	
	printf("\nEnd -----\n");
	return (0);
}
