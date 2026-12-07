Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612493;
	b=aW4AoXQOTn/kowvmqgXa/V5Jpfsi63P1PaNbW3HKkkOttNevP2pg5D8YVgLCnfuPUbOn
	 RqZgjaJCdnlEiBX/Vlxy2Augpby+B1a2spF6cLXfznxN5GdC8q/nLy0nA+g3D8Qa2wIuy
	 s0MRe0i2S49aDKmiIKRYYdjnczsrnjyGIuYgtA98uZnUgFVP0CPkjskP/X4D5d6oPK5Hl
	 xDcJRbcx8v+tRgWn1tERRigd1isYeKkcXNr24pw6Q2ZmJ9CjSsq9RaVcV1pE1TK24dNlT
	 XkjTB3uLdmazx5zMk+vIZyHZv6n9Vz81RVvdEJzFm3jCMpXIFvvhsdOH91Q7w+tLg8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
	b=1zEn4UwozsejrXw/IuRZp0441IT8XnUJnoo7I3VVdZSgK44oc/8pT0MPClCiMMsNiEVY
	 Qbx1OPKIgp8OjS/UWvYTWUOBbtJXs6YGlWxtiG2RIVMMaKFdfe3OpYyyz6kaTJCprLSN6
	 6gBuXbur4X8GE6gXlLusZ5s17Cmg05RevQpIlUvIPHPet9ny2yiSyqr+NbL6mmoFgCbum
	 7jhZYKbpgl5yNGBztZLeKEOcWTTIccXtD70Lo2yGsIy2g0a2/wPckKwtntbN32LBcdYN7
	 rdFrqtQWrOb5yuXun5GpIHfNNKpRviwJay/mSwc3zM3T+x1EF/tswy26KCMfNRTgOYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UuJlI6eE;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9370606A330
	for <linux-parisc@vger.kernel.org>; Mon,  7 Dec 2026 03:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9370606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UuJlI6eE
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38699cf08dfso4350288eec.1
        for <linux-parisc@vger.kernel.org>; Sun, 06 Dec 2026 19:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796612492; x=1797217292; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
        b=UuJlI6eE1UbFERyvhAL/VZzuzqfm2Ei2461t5izRpGnDdmrkkc4o2qM/evaHOeYgkH
         C/NFuCKVfKaJ1qCuYkpgaGS11ZqBaOa7NkMGxgP0XwkvPZ12bgTp+yWiaI/KcEOFLJvT
         qsG/uIdv2lVtRbybc/zqY5smeAImizJgixfKk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612492; x=1797217292;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
        b=MijZxE5a9WYpbn+mI3DBq9Nm+A5t4LsK/Vr2oQq0T+0pfYGHgO91NwjUp6JqepkAeZ
         d7UySdP6Qdi6hQtue7H4o6QfkoTA2BEFc8qwS2in3nvsF4xP3hr6CunSBSXtEMfU9q3M
         eOHcsjRbRhdChdEMnCy2ddRHFtI49d+DdsKDsR94oHNi8ko0J+3hvTPSlPOKC3/Yeg/C
         QNvab6qnTQKK/9IBtH78mX3DFRtvxvDhURe1Yc/RInZyBdfYrMlWfS8xmSbQlzAvjnTG
         UOXc/8zv5J9R9BQixscMXaE6iUlsqX+gu6N/VvGMDtTKAr8yhgAdXfCJ5bWB7KZh4Gzu
         pn5A==
X-Forwarded-Encrypted: i=1; AL+hErF5dpbS2+9bRgNlUAZFc2NyPVNuhmTP8n9HTDiGUNshBieCrTwEOA41/TyY12Vcbw1rfQiZcstOoF7b92U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHyNeEEfuEMFqavGDV5n4tj4bu7KC/Kci7JfZPmWLS9gIvBf9B
	ck3hcAYHKrStpDCQqz7BYIdNC7sMFSC/JpmoGrv5XltRi3asehe6P9WYgCJg1p5W1g==
X-Gm-Gg: AZFdTZcQgVDXn/yaCoAm7vRsKMQF2rLpjOBVn9AsBKElAnT0OEO5ro2INzx66L9ZD+p
	U/an/HHl6sdRA8H/zhm49l/g1DMR6paUPoFE5WUd71ygC2EDOJpt/nG9ilhBWFSI7xru2QCEBKO
	vZiChzsTtAEJykSAIbTt6Y9ZI9dE+Z0NrBTH7RuFADD1Mb7ktPpwMVyFOvvD/QPZVs1TkPirCDG
	a/ZvuF/ZK5GuneEstyOO3owqdbjHtrdo+n/j6FXeb5ZcBuOrMSO+Yky8YZyBK8IxjCrdjgJrSEC
	nHltB2tlQjEcX7FDi/13/vRfLg+a8L2AL7wtjfFj7tq+D2Fi/KSAUR+vjRlBn8GTfX2+JkT5VxH
	n117oiupOOFtuagSmQu4ug4NAt5QBZdzT5Mg7JY0vxJpgczCiXTOwqHhtTUd4Aff3SOg8j7Mr3x
	RtMM1UjOx+S6ShuJUZlhxMFxAmQ93A6yHsWmdJQteQSawI+s7Sn8tiMcdS+qDhXB57R2PRWwFR2
	+NuKlHChyNq/t+VRfoAycSsdbzTpeqNSsF97KXSNpob4LCE8IwakVc14IYBVNj/IvjiINZ7B+4s
	0FEI3hWwyVOCjZS6y83Ie2NQHn11zRsGDxTTaQTTcgipydHZxLqGx0xxwrm9DP5LuinNOgQFpJS
	YpdvghvIjkQx2vQ==
X-Received: by 2002:a05:7301:4309:b0:387:4952:474c with SMTP id 5a478bee46e88-38752142299mr9435113eec.21.1796612491748;
        Sun, 06 Dec 2026 19:01:31 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm42751552eec.21.2026.12.06.19.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:01:31 -0800 (PST)
Date: Mon, 7 Dec 2026 12:01:22 +0900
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
	Minchan Kim <minchan@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	linux-alpha@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, 
	linux-parisc@vger.kernel.org, linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: Re: [PATCH v3 16/18] lib/lz4: take lz4 PR #2216's lz4hc hash chain
 search speedup
Message-ID: <axYg7RGyOhgTTheN@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
 <axYgcgKnVdGxkv2M@google.com>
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
In-Reply-To: <axYgcgKnVdGxkv2M@google.com>

On (26/12/07 11:58), Sergey Senozhatsky wrote:
> On (26/12/02 18:33), Michal Wilczynski wrote:
> > lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
> > LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
> > than x86_64 has general-purpose registers, and tests for an external
> > dictionary on every candidate, even when none is loaded. On the 4K
> > pages zram compresses, v1.11.1's lz4hc is slower than the fork it
> > replaces.
> > 
> > Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
> > up the hash chain search without a dictionary": input without a
> > dictionary gets its own copy of the search, without the external
> > dictionary branch, which checks the maximum match length on pointers
> > it already holds. Output is unchanged.
> > 
> > The pull request is not merged yet. If upstream changes it, this patch
> > follows; once a release has it, the next re-sync replaces this patch.
> > Note the change in lz4_deps.h's description of upstream/.
> > 
> > Link: https://github.com/lz4/lz4/pull/2216
> 
> Worth noting that this and next PRs are not merged upstream yet,
> as far as I can tell.  Do we want to wait until they are merged?

Ah, #2217 was closed in favor of #2230.  It probably makes sense
to not take any un-merged PRs (now and in the future).
