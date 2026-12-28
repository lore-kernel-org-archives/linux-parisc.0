Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427499;
	b=hvPEsZkl5hb86vZsUBFy85aWlzHnrxOk9iewuDk5GquJGworRRf7HcZLHhfiAl2rJjA2
	 d+HyVKQas0XW1ZDAiecNFSZD6CmWOWGKZAzZFR91Kdn7/d+IMznjh1f6wngZCFd1IqU76
	 k029mdiMFTeF6JCaN5RhRPMdJgDKkGOWgJwjXUjq1TQiLWYK38cU7OTTf5KgWdSMRL2Rn
	 gNt2whdCfwly8t302pbM3CEAk3T2RnEJ6sZrZucACPbSyh8QofV8G1qwV7Lpuc89CKZzY
	 sml3B+7bZ99/aL1TNU5hlXhSkXVrZoUo0jGnkEqKaU6rzNUAqLUnfb/mQ8vs9r7fJgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=;
	b=fTd2YXsBHOJDexlLr+ATKNJFipiePgd9ThuS1p/UJAEHqGmZqEMgOxGk2Zb/41zLVtGa
	 qDT/LJ3IYb1aQy5MNlNBw5qsEG23Gt6f76jj8Bf3ynTF3Wou8/3WAqECAoUiWBafDi0rX
	 0W+8lRTFnpqG4SB+IkGDIVNf7xa/yK2asYET+5+hwR5aLevAGepKUxXURmv1uNhmfeoGG
	 NNx/p/AJAJ0F2P/HNb4FtLurw4uUVDat/6udyyUvfIqLRDaVn3wKuSo98UvJCeX7pq8QS
	 kmq1eVHrFU6ywuE8RzNu6BObLVtitK0ar4CdJY1ycNkNk73sfDX3j7rn2tTqOqcdpIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=IIgFwuGB;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A93EB606A686
	for <linux-parisc@vger.kernel.org>; Mon, 28 Dec 2026 03:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A93EB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=IIgFwuGB
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-95460a4e78cso606310985a.0
        for <linux-parisc@vger.kernel.org>; Sun, 27 Dec 2026 19:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798427497; x=1799032297; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=;
        b=IIgFwuGBjllecckXIxTrum0PYQAWjngFKvkO896HOtgtFT1LvHPiwUU2jsXR8iWoW5
         8zIw2Jgv4osD77PZKU3wh1be4+LZJcrKsEB13QYKcbh1KDaCc/IoSfVYbPlxzkHZmGQx
         BlfeiWmRKqvt+6nHbZZ49SAs3tw1HZn5XQDrhiFNLbvnMyZl2jDeG6/OTXtPq/5mMNUH
         Kj4/c7r1YybOgOUpy1k2SGZFhVzIBf4pdyuwZREJk0PV0lrnipEZsntgQ8/O/6WmEx7q
         XNP3H7md9cki7JYQa1CtiLnayfOPfqGHB4MhsD+PsH2nF0sqE9XN1eq/4bgDyOE3vtfb
         NdZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798427497; x=1799032297;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=;
        b=w18Duya3ayDM0mgskvFw7HK7NWrXAcCRItP9KZ6RurOVjqGu64KXvAykLQ6FDmzm6Z
         qVw/7P1bcaS5Onpo5kW44i7VPcGVvrAD8ISCoaBS+7c53eYKH1l4gyhiCMrk3939DvdQ
         r1jfy8NndUDBm0V4cz8CN0NBkXlxgVyf4eDqtQ5RerJCPJmlVxjM7M+Z7Ay5GOVauJq7
         og+RfTvPRWLgBPL352P97/EKYRsylcPZVxddiPrJk0+eWPpjjkijP7puu7zlibqJx0Cf
         Lc2/fLHJ4C+IrATqG8jzN7YapBcsTH86Ik6S06MYtJiDLfen2M5zzly+5ys7pT1UJYE9
         mKLQ==
X-Forwarded-Encrypted: i=1; AL+hErFOFNVck0JMNAL+sx+zOnnwpRKIdxmCrokdk+KN6Jjg6NXDIKjK9coGXnzok3IEqs4sl5H7e0gMA74mVP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfkYfv4c6UmVd3penEYOlvoqQSVxL0/5ZXnwUDLr9e9CHOR5Uq
	Rdd1q51qZ97IEnoD8EsnWY7/3JmKFAQH7HelNzxvQMBlGcypLHEQepef7+uk8+PVjw==
X-Gm-Gg: AZFdTZfSPFfnib2OhXhmrbT2k67Kg1fWHhFcNEls8kb7K7n7w4SA+2EI1CaeXwk+7ir
	cihnM+dRvVSUPwHrtnzh3Ri8m/SG1HlMt5Fu4136AFulpxFLE8tyGCFv0k0EPdrlbYrBQXlL89T
	/ruunLD6jKGtolZ4zdy6odlvwIbUB8cVSFKdAzoALKOiWjtIp3X1E6FpXgYuvtZyYL9ph//RumW
	bwv+FBLLr44accPqM/Re4djFcCZ/mjV6kRfqEm0JrN3GkHbNwPGeZuxkpYcJPVVeFAORdRz8as4
	ozMK6HUo4FtCkz652iuoZyidym0mqbB0fj6p+FcMJG/oQroUusbgGuMT5Iv937BNL/pCGgfsNv9
	K7iX545rz8IMvp0gS17yVe3jkD7KmgwmkOki0gwwRjRzc5LGyON3YlQgtyxVX4lU/BNyC8TCRAe
	L8idlQ53XDzwrL7YmTe4WrumShijhvLeJ+LLIk6EQ5/5SNfUlkwwBUM3vmqkhRYIWqY9M/7KsGD
	BI2IhrDeoOX9HYfIHkvd8ZGkqaYPhZEqVKrfLTEY9Y9pGV6ID5nWA9e6V5srpwEyVCnoGVm7mbw
	gSgmuv76PmaeKrkOMTVyKOR/i82Pce3/NC07DIAstRBLvhwftto=
X-Received: by 2002:a05:620a:2a12:b0:94c:b4e5:a911 with SMTP id af79cd13be357-95627842395mr3151530385a.8.1798427497356;
        Sun, 27 Dec 2026 19:11:37 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfbf101csm2085666685a.32.2026.12.27.19.11.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 19:11:36 -0800 (PST)
Date: Sun, 27 Dec 2026 22:11:33 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org, Andrea Parri <parri.andrea@gmail.com>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>, Nicholas Piggin <npiggin@gmail.com>,
	David Howells <dhowells@redhat.com>,
	Jade Alglave <j.alglave@ucl.ac.uk>,
	Luc Maranget <luc.maranget@inria.fr>, lkmm@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	Helge Deller <deller@gmx.de>, linux-parisc@vger.kernel.org,
	linux-arch@vger.kernel.org,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, netdev@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	Akira Yokosawa <akiyks@gmail.com>,
	Daniel Lustig <dlustig@nvidia.com>
Subject: Re: [RFC PATCH 0/4] rcu: Order initialization before the stores
 after rcu_assign_pointer()
Message-ID: <33e532e7-3c75-4fc9-b5e3-b42369321419@rowland.harvard.edu>
References: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798403086.git.mathieu.desnoyers@efficios.com>

On Sun, Dec 27, 2026 at 03:32:22PM -0500, Mathieu Desnoyers wrote:
> On arm64 and parisc, the memory model allows an RCU reader to see an object
> before its initialization. The reader would then follow an invalid pointer,
> and could crash the kernel.
> 
> This needs an updater which does two steps in the same critical section:
> 
> - it publishes an object with rcu_assign_pointer(),
> - it then stores a pointer to this object in another place, without
>   rcu_assign_pointer().
> 
> rcu_assign_pointer() orders the initialization of the object before its own
> store, but not before this later store. These updaters do the two steps:
> 
> - RCU lists, when an entry is added and the entry before it is then
>   deleted: sctp, nf_tables, mac80211 and TCP congestion control.
> - RCU lists which are also read backward. list_add_rcu() alone does both
>   steps, for ->next and then for ->prev: the namespace tree.
> - rbtrees, when the insertion does a rotation: xfrm and nexthop.
> 
> Only the list users in networking and most users of the rbtree were
> checked. Other code can have the same problem.

It seems that things like list deletion have other problems in addition 
to this one (although this is a particularly bad manifestation).

For example, suppose you have an RCU-protected list containing A, B, C, 
D, and E, and you do:

	list_del_rcu(D);
	list_del_rcu(B);

Naively, it would be logical to assume that a reader traversing the list 
could encounter A, B, C, E but would never encounter A, C, D, E.  But 
the unordered stores used by list_del_rcu() do not guarantee this.

Maybe a better solution would be just to use store-releases in 
list_del_rcu() and related routines.  What do you think?

Alan Stern
