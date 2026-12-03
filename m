Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264817;
	b=3tCZyO5uCvbj3LzxB+zorhg4uSWP8/IXlRA6y/xwWkfP9lvd2DTM6Rjc5cnI7DXSLuos
	 9/X4wmSyHtL1K+U2gPw+g5Q36ucfcG1jSefASjqT2pkTCYlCfNFsM+9SBBXYPXsQBBlzt
	 4tj8PG4EDlqMyeH5VG4Wgx9q4KoWT9MmyUYngIOqFb50JlXzzuXBbPrKtXL0vQF6NHBHF
	 Gu1azvbteoercvbeLmjlt0NsZckqqGoWduW3h6/5VR9qztdbrFlJ/gvNLlE5SEEKEds1Y
	 l2bKiJfKHxAukiXg1szMVNqKpRV5jtl5nWGZQsPBSdSAoQ10trEYtnvq+LpH5Yp9TNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
	b=yLUEiSmHBu6ieuo0GN7U1DKISUgvge0FzTlCMZIJH/Fo4CqhAMgCvEyTlEbN0gSIlNEP
	 qNzbRJq1VCXZF7udYy+qZwqkG+yAx2XbHDmtJr7unNbZ3/iLqylfGNplHmd+RqF985jZn
	 vKyOdZdavEB4vhJfZn2Kj8MRhScacUSJU5V8GxaDfqyPNT1KeUruUdyg07TkExdHe45Jo
	 Ct+VVmKmRy/FVc1NWwU79336sHZIVUt7uE52Ft/V9HPoIlSxQ0HLuNZ9eDrUnOIIbDJ14
	 W7cEzBUZmcHJOfp9sTCJ50Sch7HYFFHXYB/3mGKTAHrEKr+Ky6mt8aowYyauwIhGEwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WIlzO4tH;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242DB606A333
	for <linux-parisc@vger.kernel.org>; Thu,  3 Dec 2026 02:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 242DB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WIlzO4tH
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so6645333b3a.2
        for <linux-parisc@vger.kernel.org>; Wed, 02 Dec 2026 18:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796264816; x=1796869616; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=WIlzO4tHKIUWC4bUQ3VSLTRzOy2sWBDPupyMKY/n+y4wuPoRs89MMbGqpSbP50BRSA
         DtSWLR8s3CGaKxSjRN4XoUg70o9sOnjiGqkayrUiEHfATPWjNFgaKjp+UifpQoeGkp93
         gDXL/6EE2K9VYbzKyTRoKLvgLNWL5i9vf3I2k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264816; x=1796869616;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=Uaca6WPcd2GJz+/u9UenI8ccYkDRkpww/20o2BZRAT65ytNudp6Id8ih5nxVYR5a5j
         7U2XJgMaurtgartWz9YD4UQQLOvH1ZZ3pVc9UIMYIhYer/REpP5b5xXZXquTvcvFc8J/
         NJxnfIAJBxM96ZvUQBpW7ovulGlCLQ2sKrpaCWCcY5vt/3PPE6hkAXAUdFOyBCPlHnVE
         Lg7yHvHiAu6A4AqZWKgh/q88bt/av+WKFPNY0BmZdWPRWBn7Ua22JDA4Po45Ch0dUkkm
         xj1lsYYemGxUy7eTJ8rVxEVaRiphH8FUz+5jvJwqS8Jf1/k2/0mLcMHYBqJd3riMqgOA
         cLQw==
X-Forwarded-Encrypted: i=1; AL+hErE1R9aSUNy/Y7KE5PW4eQIyWaHAwBzI5rv+9nOerzwruomiWmsHpP9spRLO5EHLKPhhDoCC/9GsDg8iJew=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pB/h8sLHDPb8DZx6xfzAFucGT4r190JhrGs+cBS0yOgNUb+Ie
	u6iS5oOX6yDHFspETTJ4MRHq0tHdQt5v9tHp5601+iwjFihdbjcSIbJGDZB19xHDmQ==
X-Gm-Gg: AZFdTZcZqc+vNM3RyX+omyNOyl3mMv77x7fz6y9Rvk3QFcbaKa43ZX9BezfQRkrjAs1
	lFbeREPIOdKsKy/91cGrH5KU/qIoOUUS5jHwJpZaNuH7Lfx5XzQrf6X8YyAXk4E0rNCQR2e/W33
	nG9gmhJveE3O41qQ8G9yiB3uQWcU9NiHfKwfjC8LBkmTFuXU/ZcrDcW+itmoIg4OGckUC8x97wb
	JujI5KsP5wAm3rMic4ISJaonazBTpE2mEw9LecgE+WkxV0YZeyH+7CYXKlvytDWfEogOo4zx357
	h+zHqqp6ypP1gX7jkoIjkkRIMYsTeVIOsdnInKh8IL7Mfh3EWkXQDx+VzfJlxzBNcpes8+V47V8
	55hFvJHX7pRZu++NxCy482CuFl+tN7BB1XkGRU+x685URWTQdhbCXXrRg78LC2o6s5QY1yVFcTm
	9oCHDWoXcg6J74ZibEVPJf/AGcUtNRdThGPbDR01VrAQkfa2FsQS5NAqrMFcWxVOCqMXrNqdVL6
	Czw/hfyNtU3zLJ2vnoX3yYvp06khw3C/DXbwme72YhJRiCUHdoh2v8uYiCDeu2LV7qjZ4PLozDy
	cbW8mSWV8t8N7z8xouN+saRvQtR1C/0S4t/AHvGGvAtQsW5akvew5nJh5yERyns04GrGqA==
X-Received: by 2002:a05:6a00:1ca7:b0:880:4b56:dc28 with SMTP id d2e1a72fcca58-8c87b9cfac2mr43595284b3a.15.1796264816319;
        Wed, 02 Dec 2026 18:26:56 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm19327408b3a.16.2026.12.02.18.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:26:55 -0800 (PST)
Date: Thu, 3 Dec 2026 11:26:46 +0900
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
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axDTLreo7yRoRPrp@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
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
In-Reply-To: <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>

On (26/12/02 18:32), Michal Wilczynski wrote:
[..]
> +++ b/drivers/block/zram/backend_lz4hc.c
> @@ -36,6 +36,16 @@ static int lz4hc_setup_params(struct zcomp_params *params)
>  		 */
>  		pr_err("invalid compression level %d\n", params->level);
>  		return -EINVAL;
> +	} else if (params->level >= LZ4HC_OPT_MIN_CLEVEL) {
> +		/*
> +		 * These levels select LZ4's optimal parser, which on a page
> +		 * compresses 2-5 times slower than level 9 for well under
> +		 * 1% smaller output.  It suits data compressed once and
> +		 * read many times, not swap.
> +		 */
> +		pr_info("level %d compresses as level %d\n", params->level,
> +			LZ4HC_OPT_MIN_CLEVEL - 1);
> +		params->level = LZ4HC_OPT_MIN_CLEVEL - 1;
>  	}

My preference would be to just return an error.  We should not correct
"bad" user input.
