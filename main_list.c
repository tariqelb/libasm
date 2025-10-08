#include <stdlib.h>
#include <unistd.h>
#include <stdio.h>

typedef struct	s_list
{
	void		*content;
	struct s_list	*next;

}		t_list;


void	ft_list_push_front(t_list **lst, t_list *new);
void	ft_list_remove_if(t_list **lst, int (*check)(void *), void (*del)(void *));
int	ft_list_size(t_list *lst);


void	ft_lstadd_back(t_list **lst, t_list *new)
{
	t_list	*head;

	if (new != NULL && lst != NULL)
	{
		head = *lst;
		if (*lst == NULL)
			*lst = new;
		else
		{
			while (head->next != NULL)
				head = head->next;
			head->next = new;
		}
	}
}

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


int	ft_lstsize(t_list *lst)
{
	int	i;

	i = 0;
	while (lst != NULL)
	{
		i++;
		int *v = (int *) lst->content;
		printf("%d [%d]\n", i, *v );
		lst = lst->next;
	}
	return (i);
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

void	ft_lst_remove_if(t_list **lst, int (*check)(void *), void (*del)(void *))
{
	t_list	*head;
	t_list	*prev;
	t_list	*tmp;

	head = NULL;
	prev = NULL;
	if (check != NULL && del != NULL && lst != NULL)
	{
		head = *lst;
		printf("list remove if \n");
		while (head)
		{
			printf("start %d\n", head == NULL);
			if (check(head->content))
			{
				printf("check\n");
				if (head == *lst)
				{
					printf("here 1\n");
					prev = head->next;
					del(head->content);
					free(head);
					head = prev;
					*lst = head;
				printf("here -1 (%d)\n", *(int *)head->content);
				}
				else
				{
					printf("here 2\n");
					prev->next = head->next;
					del(head->content);
					free(head);
					head = prev->next;
				printf("here -2 (%d)\n", *(int *)head->content);
				}
			}
			else
			{
				printf("here 3\n");
				prev = head;
				head = head->next;
				printf("here -3\n");
			}
		}
	}
}




int	main()
{
	int a = 10;
	int b = 20;
	int c = 30;
	

	t_list *list = NULL;
	t_list *temp = NULL;

	ft_lstadd_back(&list, ft_lstnew(&a));
	ft_lstadd_back(&list, ft_lstnew(&b));
	ft_lstadd_back(&list, ft_lstnew(&c));

	ft_lstadd_back(&temp, ft_lstnew(&a));
	ft_lstadd_back(&temp, ft_lstnew(&b));
	ft_lstadd_back(&temp, ft_lstnew(&c));

	printf("-----\n");
	printf("List size temp: [%d]\n", ft_lstsize(temp));
	printf("List size list: [%d]\n", ft_list_size(list));
	printf("-----\n");

	t_list	*t1 = NULL;
	t_list	*t2 = NULL;
	ft_list_push_front(&t1, ft_lstnew(&a));
	ft_list_push_front(&t1, ft_lstnew(&b));
	ft_list_push_front(&t1, ft_lstnew(&c));
	printf("-----\n");
	//printf("List size list: [%d]\n", ft_list_size(t1));
	ft_list_remove_if(&t1, &check, &del);
	t_list *size = t1;
	printf("List size temp: [%d]\n", ft_lstsize(size));
	printf("-----\n");
	return (0);
}

