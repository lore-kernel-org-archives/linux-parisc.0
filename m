Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606067;
	b=4etpawti+vfKaSxLJBXJRYsdK5mHe7jwsmjq/ScbHVLbmu9tpqDIIcNHmRUiA3055/ht
	 XSab4Ly/fIOVVn/OU/2lM17cWyTuqWMMO3/Al7uD82nbvq0KnjTrVbvEm9CqNeuMwS77g
	 JzZXWgwx7iZNXXvstHYk/+bGFBnVUTecK58jmr/2SUUivPrEGDB5AQCYMqIlwpa52sr+z
	 3u3Et7onqTmJcKemUdJcnxt6b8bXHEy+dXBRqwio5TxOpygdwCMm+GphMUZ0kMDJd6V8j
	 qehnV4Bnkhw+xRskQ+VlpHroqVJbWimeGHBcz+Y0jragfaupy5pz0KX00kk3w1wOb9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
	b=e6LLXzAKRtj1Ye8aScosVeZbd7QfNYbjb9MBLVp8PnFEQldl9zb8HHgJccVbMcvpVA3w
	 a1w5lJKmY2KBT6FUJ8DWCSn0GKeiQ4bQp9Hf1XYudtkL5DBDx915Gw+294QqqRD4dIcAU
	 t67c9a9Vkh8d3SwMo4XaAq9t1vPjP1QAn79dLTbPkqkk9bXhrhEGWRoA/3QrkAmIuLjk7
	 ihOm3OdIvA9nF1ngGJYtxL6OFrJy3/93JgM4LeWHsNRrzDwDzB+IJAZ0Q+MnHIjqDGxi7
	 dHyeij6LUaIACL5j8g5Dd8/sSmfp8IjJmjtdUf6RbD8tesntKSrr6rcPqOJ6Ahsxxiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="QuBUKe/e";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEE4606A685
	for <linux-parisc@vger.kernel.org>; Mon,  7 Dec 2026 01:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DEE4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QuBUKe/e
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386ab9ab619so4551841eec.1
        for <linux-parisc@vger.kernel.org>; Sun, 06 Dec 2026 17:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796606066; x=1797210866; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
        b=QuBUKe/eXrTIEL472se0+2cMsTawVl7QwWVb55VUBPONvlJ7CX1HBYFsWQ+AIh3hf4
         J6z+qtK/e1WV/8ATkpE7GRAFyfrqMC24OtlLep5iqiXNKbrcHBCmrPc5E1ByOnwz4KG2
         9ylC7iThCOcN2157tzXGLtAQSnmvy/1oUUXXY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606066; x=1797210866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
        b=U83noicp9fhP4IhC2qntj4dEVC7aKEhPtCOSbpwGdZpnEAnU2OmkNY0AJ+7SYdxnmI
         BX+lfBQsEtcTYDkEUXKliwnzD4Fd3ULcspuWEEnYJqXiUdmjXzmrLkBAx+XDZiAt2r7o
         WcQGKLslQ0dxVCJie+5qajV2b9hxhD8IFgFoQuR/weu6gHqvyZiHOgCNhp5gdkQsr09w
         umv+r7zLnOJzOuX7z21ccidpLJ4uyZSRCnFQ08P7iBakF1oOTCOx7VVJlOrL3nP5skQH
         NO7s9c9diqHtkRFkHqWwYSwxgWdMua6nD+9Ycyw1jiII/6ilSafmuyH39FN3BTCMmmhn
         Wajw==
X-Forwarded-Encrypted: i=1; AL+hErFamzzqEuWxfVwpkQo01HSk07loMv0yD2tgGiyoQaDZRYtUBWaGQnf3umhPYAq20D40qmPPNAgltWbak6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHC+ivJBHkbkhape32xQSZOjgznY5avcCb5OqHEDmcEfREHAViO
	+iq7wJ7RNJ9BmkWrM6KbnMjTwtirlj/S2BjpH1Wiq+l4oNCpOPAvSECbMbqRUAoQUg==
X-Gm-Gg: AZFdTZetkzMP/MwdoWkC5UyxhWz83zyjLlGuwryfADzres0xTTgjQasOSo0G7ZMx91y
	pDgZcr1yvQ4hCajZrYyLgHqUhuDHyHUt+N7ybMdh4FVNSvnrIdGnsi0cfaEVCDaR4Fsz4JL0vHT
	5exjKatazUi5PbyON0tBbcDcExERppmhmVcWTw07X3zZRD73K0G9eOC9U1iQdC+iwyuwdTOAWoQ
	Wf0k3NPcT4XSrGHCZL3HpLZOjivQw5EoOunNvSwnyQYbpFMocqc+DCHV8+k2EXVpkCTLcZtWMQM
	Wbc4+JE27pslYWipMMCkq/blqe+w7DXcnKrlLP/FmDIOAaVhXsUV3KM3KTdwiPJA7GixX5Q4aCh
	OZ+Yob8JZm5ZNWLMrKVrhgSe+jgN30X9ZBgk9rqZlFSVIUhMauF+Acar1Iz4DK9odnvyw5bFOsc
	q2OMKd9Kv82mXSxKkKyOrL0HSY1i8Xbibqu6QyK/TQiLnDxGTsCzIHW5jm6LD4PILs4jZ1gXXVs
	n+Tydc5a559PlICpEeWi7iluBf+qtfgUUkMexHNVNuDcaaiZvDdQOc1CuQT4IkFz/M6l7jdBLWi
	fqWVPZ1mRXPWR3RkIE8LI9jobRAyiVtTvl4SYGC2o7GLnujBuYZeHSfP7nxeTrPIdwsXxd3cN2u
	stNc5XxICdrL14Q==
X-Received: by 2002:a05:7301:a05:b0:387:46bb:75f6 with SMTP id 5a478bee46e88-38752129223mr9035367eec.25.1796606066300;
        Sun, 06 Dec 2026 17:14:26 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm55257609eec.10.2026.12.06.17.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:14:25 -0800 (PST)
Date: Mon, 7 Dec 2026 10:14:16 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Richard Henderson <richard.henderson@linaro.org>, Matt Turner <mattst88@gmail.com>, 
	Magnus Lindholm <linmag7@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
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
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axYIOrW13VTnj8D3@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
 <axDTLreo7yRoRPrp@google.com>
 <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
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
In-Reply-To: <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>

Hello Michal,

On (26/12/03 15:25), Michal Wilczynski wrote:
[..]
> Or I can drop the patch and pass the levels through unchanged.

Let's do that?
