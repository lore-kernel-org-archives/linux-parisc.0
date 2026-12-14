Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274109;
	b=t3J2MVOHSyvf1iIZ+iOpO6JCre2V2r0jDrkfZQfsbqyqzmwuuH6KZTnxEVeymgbHdr8b
	 mMtmC6hE2zY1MccTPSTNypUTqR2+SI7i6bNGeTv4dhbk+A2yoPfSfn14gTJXwnvzvGlL/
	 lzSO+a6hkWW+0zgEICvrWJtGfm3azb2qxalXS1GbqKxUzOFNFdLKI4FSto45yUZ64L+T1
	 pANgnv+aXWNhhig9BBDohCFJa4mPJUVJPSNPJNC4YRnjl4hwesvPtUunv/PtThfMLowHK
	 l6iqBaUGH1TBue4lZh9iPky7bejL9JrlP4AbPqkEVHDASe48nfCJMrisZOtWE+zk3pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274109;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D5S/UeaOWwdAJeC3+Ib1QHXQ92ugkIZdM6m+WU9NnDM=;
	b=lEWE6Nw1Yt+Y3inZS3Q6XGOe5pszu/jAAyuE8ZUQ+a+C1gV2sXpdSYXSWmEJZplfDPGw
	 8P6ScS5C3QmHmHZzN/PuHGVX1IZ7RZ+LfxLVNR5AjfhWgmivWG57xpcksFuZ3mJj07i3Y
	 tPiS/dEoQs5jA/BDK1kTbiJl3H6j0t4xS5F5ippnlokI7CJweQzTJJiieGBy23MLOWbSh
	 PDEtwwgY4lvjavLVnh52/sv08rroPDKyLd7ZpiOzXwjIPKVVNPZ3ffuydS18bbzqaDE3Y
	 4rqKb+Vshv5ZM66eGWLcfqVWJ5h6iR/EnGrCS3Qb7JJNom3mOL889rUgiFfqx644dcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCjU9r9H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD6B606A683
	for <linux-parisc@vger.kernel.org>; Mon, 14 Dec 2026 18:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCjU9r9H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11EC01F01572
	for <linux-parisc@vger.kernel.org>; Mon, 14 Dec 2026 18:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274109;
	bh=D5S/UeaOWwdAJeC3+Ib1QHXQ92ugkIZdM6m+WU9NnDM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CCjU9r9HWUlgoAcWQWBQkY6dc2qsaCODsDOngI57kllvo/dZ7Rcbd6uaNo45Ootjx
	 oEqnmKOeQ0k4uq8sWGBjlRX5RgQzxTgMxcnnj/+6fLzIhIGOjsadKHoIusfD9qk5LD
	 6vlNfCZBcESWxV5YDqwrnVQ99KyYBTp/bO7W4a/1q2h17ZcyH/0be3W+dPSyHfK1UP
	 bIyVocxdAJW+COskXB6DlEGFbdSnb+S+1tk6Y1DP9DwQZ1+KxWsmw3vzSTNjyw9Dh0
	 5etPWKsA9yi3oNkU/N0RpZf8X4b+4fOjfCye47Nm/H2aqjn5UZdT0ArRw0Q2j6YVyZ
	 rogpsybvGhq3Q==
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94958650b09so353938285a.1
        for <linux-parisc@vger.kernel.org>; Mon, 14 Dec 2026 10:48:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE+cU7dtgSIfxDcg6ySrc3YjohXaaB2OlBO3kbWwKnd5BElKfyDaBKD5cNSZYOPcpOPCCJGSfyFbs2X8Fk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qBNu9wuH+FUEki2t3qU+ZXFh5+B9EonSvRZ9NrNZppap3DyBZ
	gryiC0blQ7kb8uEu0bEWC/sDeZZ2iXpdWz7qtpeg0SrVu8ifDvtWGsWi9lfqxzs006WYLKx1PnK
	/eQHzV/qp0RThVxOktRRBN+kmZYt4Yi8=
X-Received: by 2002:a05:620a:470d:b0:944:dbd:8253 with SMTP id
 af79cd13be357-94afdeb2f9dmr1534340785a.59.1797274107442; Mon, 14 Dec 2026
 10:48:27 -0800 (PST)
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
In-Reply-To: <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 10:48:15 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
X-Gm-Features: Aa3M54ox9IkJoEbD2MuokoXFheEUfWjK0Ri2gVGrjvuR0lQMuXEWo_VUAoc42pM
Message-ID: <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	mhiramat@kernel.org, rostedt@goodmis.org
Cc: mark.rutland@arm.com, peterz@infradead.org, ojeda@kernel.org, 
	david.laight.linux@gmail.com, kernel-team@meta.com, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org, 
	Juergen Gross <jgross@suse.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	"Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org, 
	Tejun Heo <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>, Will Deacon <will@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	linux-arm-kernel@lists.infradead.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	linux-mips@vger.kernel.org, Yoshinori Sato <ysato@users.sourceforge.jp>, 
	Rich Felker <dalias@libc.org>, John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, linux-sh@vger.kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org, 
	Michal Simek <monstr@monstr.eu>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	linux-parisc@vger.kernel.org, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, 
	Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, Marc Zyngier <maz@kernel.org>, 
	Anup Patel <anup@brainfault.org>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:24=E2=80=AFAM Song Liu <song@kernel.org> wrote:
>
> Hi Masami,
>
> Could you please review this version?
>
> Hi Steven,
>
> How should we proceed from here? We are already at 7.4-rc6. Shall
> we add this to linux-next soon?

Hi Steven and Masami,

Could you please share your thoughts on the plan for this work? If we
decide to delay the set, maybe we should land some of these
s/inline/__always_inline/ changes soon?

Thanks,
Song
