Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612292;
	b=soBeeTGCWQsA3IFRXHYZIE8xNyGvAM5faFsZLOH4G1vf8VvBE2ilEdH8V6pRhIYXiikd
	 Dwl9pMgIdjYhxfxIZys6nrsd3AM6CwqtqIXAHlIqf4zC0d0ByATwzyIa6ZydBFViTMZGM
	 GRLdhEDt8DZ1sYhIiqrujvYLJJzu4tx6DtvtNz1hqtxTA0MEd6jaw1qMjXCAi8aRF3jFd
	 ykqJLXbbnhINsJwO4P+uc+p5/1L2w915Uq3B02HfBOxxNuSmUAS2XY/9XPEp39b61M8qx
	 /4JFFDJcILa5gANqlW47Nz4XznaZcRUEf9ZcJeKf6NtGkt3eXIRxIGxotUGd4H9nLlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
	b=uAGMd1LHzsCQGAv6K0JLuFV0QX9U8Mj/VmheRDMXKsfAEcej9NzXj2qisoIbSfcOjnQ9
	 8c+ASbMDwooE2SQ/zVLhfOM6Phj+PnQGK4+82//bHRvWhe4WVBQDzTehBHgbUiEarZ5h2
	 FfJihdmfBzsxhnEpoIusJrjApTvVML7vGxY+uwNRkp762B2BZJKXZu3/K8XcwC7um5n/v
	 yxJUtIglmrODy+m3TXO6jbRPHrVefjSZwvrAUUaay/eAsw7xfUUd4D45JdRzDWSLt9+i0
	 RjKZil9eDL7leZ/TG9Cs/ULoidBX1o3LvTmqyWG7NjXwAFZ9E4lr4w5dQvIs/m+pSfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JlQiSnFg;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD32606A330
	for <linux-parisc@vger.kernel.org>; Mon,  7 Dec 2026 02:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CD32606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JlQiSnFg
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-170135e43c7so7100039c88.0
        for <linux-parisc@vger.kernel.org>; Sun, 06 Dec 2026 18:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796612291; x=1797217091; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
        b=JlQiSnFg47loE7XOhEBTjf0AjYb/s5/57FgJcBigIy1WBoaFgls6T8iszOqZWG0gpi
         kT8EWDhV5b+ktNDKEZb3xquLOI5nqRzlFretf4Qs1670cd1LAQByhZhB0ok7J37UAyn0
         zwv5SSDuRv4QJqypI27ODlOIJNETevWX+Khh8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612291; x=1797217091;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
        b=qSka9Kng/AmjvB4ezvHXzSnmhicxYxspXt6Ku+uh9Tkfwu17JDVAoAk+H3eF2u03EY
         Yey2C7JTNy/AuP8fwfZrQx3ZfEQMwqZUsN1d3RkQJha4+61VykyDQKJI5EiaZwU7Ylny
         dURVvPuU+ic8hXQkP9Gk227/ehhZw6yE5JzFKHXTxj1mR3oCVGO8TLS9+VcNmpMBxZY4
         +1lDUIehxQO3t6rRTf1uDCK77HMLYFf7g7EMPigQPtlZBuRN2xNa0dx6SehXdC4Ln+oA
         cjDcZELn8Ovd7qPPEldiN4TwFWpNWL2pmBK7SspCrY5D+JKOQyKbyAMIsKkCLNgdOLUh
         8K9g==
X-Forwarded-Encrypted: i=1; AL+hErG8Rz+63wnHXWcqE5ufUv+WbtyEftC00zDnruek7X79FRe0retW78R8CiaCPP9FAvAKhtVzXEeVUyv5sE4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CEO7oxj9plLp5SokTNSz7J8AIn1giSPsaGHl3SW98CGGuPabC
	tjQn2YGy8sID2mU3/0n7K2YMPlx3v3z02hWveV1TC5lNaQm3isvtVHQwJaGCEo2IRA==
X-Gm-Gg: AZFdTZeJeKcrlRvaRLTldS6Vun9aS528WBGcauCp5hLaVbq++bIE4S0ljfWipAIfoFp
	yp+ab4F7UkTNVJgyoFPIklWtFh+ZycO6fTh6yWYEWcOZztTwVp8teBA4VE8gwgRqryFbhL9WttS
	ZQOMcNM9VKypnlhhAfXjDk4t85tG7HhGq+6vvRoe7lhgVHnbt6hKSQ2Ky6N0arvOXmwQhXT8y3F
	aXiH+p1Y+5pdkgBgDFYwKus2+nc+22k8TywI70vgg1aEHgvuPqsOg5bdD9vq8i0FA5GkUSDgRAW
	9nSlrxdw2qXv+r6QPNzpAtye5OsKYgFO6h2fD60WXLYUOgQEhMf67eeh/G8hd5AwhGlHXLxX0IW
	hMTuYUgiAFyDdOKPexCAY2R7PusiJqq+JHO8z3BYIkSu92I00K7T4HpykMaJKdOFFSpddmUud8R
	J/cYjDzpdM+Q9U/1g9fQkSWsDekr7RTIxnYogMvLpA59yptZW0dEUMZ3JG3k5VY3MB48AsO/BYu
	CprXDQUBJumfOlS+VpHCrmwNRuftFmhkoxguBi0vYhiI9uiZJ3CfU52goisRT4Lmx620AiboanM
	IJJaJwWdakhUqVSOd1GhDIyDplYDMx/P6vAMo6gtfSmZZzsuRhIhTafy1zXa2rXTGJcv
X-Received: by 2002:a05:701b:270d:b0:1b5:32d7:7d73 with SMTP id a92af1059eb24-1b5d710bb33mr9853377c88.30.1796612291287;
        Sun, 06 Dec 2026 18:58:11 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm34601597c88.0.2026.12.06.18.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:58:10 -0800 (PST)
Date: Mon, 7 Dec 2026 11:58:01 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, linux-alpha@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 16/18] lib/lz4: take lz4 PR #2216's lz4hc hash chain
 search speedup
Message-ID: <axYgcgKnVdGxkv2M@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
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
In-Reply-To: <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>

On (26/12/02 18:33), Michal Wilczynski wrote:
> lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
> LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
> than x86_64 has general-purpose registers, and tests for an external
> dictionary on every candidate, even when none is loaded. On the 4K
> pages zram compresses, v1.11.1's lz4hc is slower than the fork it
> replaces.
> 
> Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
> up the hash chain search without a dictionary": input without a
> dictionary gets its own copy of the search, without the external
> dictionary branch, which checks the maximum match length on pointers
> it already holds. Output is unchanged.
> 
> The pull request is not merged yet. If upstream changes it, this patch
> follows; once a release has it, the next re-sync replaces this patch.
> Note the change in lz4_deps.h's description of upstream/.
> 
> Link: https://github.com/lz4/lz4/pull/2216

Worth noting that this and next PRs are not merged upstream yet,
as far as I can tell.  Do we want to wait until they are merged?
