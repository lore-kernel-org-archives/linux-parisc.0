Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513138;
	b=CfjvKf5ozF6THjfkfyZEeRsBZoF1vlogGL2j7I0HykiQLTNE7yDSd4zFoSbI+nUPBtmZ
	 MyWl3uKV3drkx+Dbo/3HMjOxxw8EL0YUHmDNYPTWBf6ngWHxPwH4fe3j/gtKoH37t9opD
	 GaSj95VKYSEmwsZugR3CORA78TwTe6zhTLPDi3MxzLo7VM0rf3SuLCna1W5DVxpTod8sp
	 pG44xl7ZwNDNS2W53QmYQp7yDT0YB7W6ZV/pSUHtAGcV2PwY8AesL42l5xS7xxceD1D2N
	 bg99nUdrYIQrq2jsIKznwRM4GsXR2zjaj94KEziz483kB71BX8BqqABDUbf1wzqEldA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NiNUua1gJDGf3xCw92bIloia5/NpnOthHUgywLgDKT8=;
	b=pIXY3r7MNS1//OiXFJ01XtM1pbxeb0A0ugwR5VQxNT805ozwuBhU1Ds0An0IsS7tBcZ0
	 GvEOfv9TW+35vUqyKt2ym2wL2KD9dounuJt9xIrwpjSElI8pDAZCqlTfQkIH5i+LhDAm0
	 HEZNV4b/UjNb6my/okWcvhbXSUB/Sqm9n4W03eQaiEnCSiozUc2mEKGQ+tWwN+QnkiLh0
	 jNC4fMyScZWgDzpTP8Grx9i1JRG3Lrqp8Afxorj4TCHkwZ8YY04wgfLASLwv79tkNMNyk
	 jsFJW745goTisxZA2NiJ8AGRyPj2iSMjcuYY41lETUvPUh+SyOJsxtI/izRFKHYXdJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3m7TJT+;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C94A5606A31D
	for <linux-parisc@vger.kernel.org>; Thu, 17 Dec 2026 13:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C94A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3m7TJT+
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so753311f8f.0
        for <linux-parisc@vger.kernel.org>; Thu, 17 Dec 2026 05:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513136; x=1798117936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NiNUua1gJDGf3xCw92bIloia5/NpnOthHUgywLgDKT8=;
        b=g3m7TJT+c88UTZ0q7FVPoxQTg53Bwg+wkPkofPpwMpXY0IYk0ZqgI8aYipRYJ2f2hN
         Vp3nmv5II0LGri48HzHKofXDw0T6WHfqEvESSMsI5nrAy/zLxlQX6jMeZ2NJO6xIWR5d
         l5RJYGO8HB39CHKIP98ID9BWgL0KdO6mBbwmOAhIyLeUF2bVgyWbFU4uWIwI+ubflVy8
         VxBie9Ib0cKcFSZ93gimP/EQbiDXJIazuNt6oBa++mQe3bx1t6vSIXFCsIWD9lA7qF5k
         aiy7kCvzS6IF+6wzPjZFXv3Gf10Z3aqiHrKddP3iN8Y49CqmcpYzsU/Da1PW8CF4t9Kh
         bvVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513136; x=1798117936;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NiNUua1gJDGf3xCw92bIloia5/NpnOthHUgywLgDKT8=;
        b=AbHS1G/oH7kJQ8UAE0Hxo9CUpKz+xRcN/ujKQxUQXkTTVpoVJposSgE1m654U0sJDw
         ZRMuj7tpBuVdhr5jsa1SNykGpHihT98rSkjm47i2zEJk4ttT9K2eIqGr1jbv7/bsPMV/
         A21yZHyrSiYifhn9Wap9peoUMUupX9Mvpny4c/SJMKfV3QhWGC2oUCi/HP4ZR4V0SUKb
         /Lkwt50ycfN6u9BoERQWF+2SRb/4DKtoOzy0hM05cV3eGbNBdZO91aJk/p2UbE+D1RLY
         1+u1P90OueM3GR3fxZgMYJsKragAEioCqF4Hk0X50KLE83haN9DEOzjU+AhyS7r06RCL
         yXVw==
X-Forwarded-Encrypted: i=1; AL+hErFIAei+DZT9yVUUuRnSeR3ocMrCPCm9T7kdesKvmLF0r2K4uzhYMKKZbwz+BPtQ+fuVoXY7MH/uc3dOD8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvVnBchDlVAksKR60GzyDs12YqYPz7XnB6lUGP8zMB7hyfsukf
	4w0R7yBX4/wQQ6EAUNfHDTEr8lCQrVcN0EIsQg5u5X3BS4+a8HyuVTQ9
X-Gm-Gg: AZFdTZcxHMu0RF4QxVqPyL61cUrBldqDpd49a/Xj9JIspKvDBoyXTJ7S9Mb+v9+diFy
	JwJXKWJbCRtyyt8B/9UpC0Rf08aN9/c29cZG7X6yzC0sHkT8PjECamvPFBNL8oeemuKGEsIOP2O
	rgYDkAJ+yQt1fH+1rTgVzP88iiaGrggQcTFzXnxHjgarmr4gJ161Rn11lBubrNuELc76VCR8Zgd
	itLCAPO9UpUr0UG3U4IxqpeAivFrjPNGgEmDqt4Uqna9zSr3ygy3GOfy+3srSQC7/IrLp596dlK
	5uO+3OdbIJP0eYWSScqjRnXbgU60ptVE9tAc2zm5mvKi3AiuNrTWHSNfLgBMlQ38jN9x29M9V/t
	rrMORNNVdZKWBdi++xDFhd5nBKcx/e42xvijQ259DWr7Fn4qJx5V75P3wXjzYl8rhpFetuOvykY
	E3A7Qflk+Tbrsdylh0RsLRPAAEEeww5ab5Md7CyDEE3oE+t17GJ7/mHiSk9orrT4KzZ8FFSUakr
	iYjmstRKUGuprMUz7sccQcqlWOEIBE5LEFoA/RpCMkdRQe4+QPUFlYYkScZNuNDssyAckKlc5ou
	bCcf/RAH7G5xEJxDBobdkFkt3mVC8p/oD+3rm3RtOhpQdCQgP6NQLnLiyz2dLiFJZkJQajG9swL
	9MWwxb2+Isa8=
X-Received: by 2002:a05:6000:2489:b0:4e3:7b17:2463 with SMTP id ffacd0b85a97d-4eb83caac3emr7030726f8f.6.1797513135945;
        Thu, 17 Dec 2026 05:12:15 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7cesm12576981f8f.24.2026.12.17.05.12.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:12:15 -0800 (PST)
Date: Thu, 17 Dec 2026 13:12:10 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Helge Deller <deller@kernel.org>
Cc: sparclinux@vger.kernel.org, Geert Uytterhoeven <geert@linux-m68k.org>,
 Chris Zankel <chris@zankel.net>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>, Max Filippov
 <jcmvbkbc@gmail.com>, linux-parisc@vger.kernel.org, Andreas Schwab
 <schwab@linux-m68k.org>, TAKANO Mitsuhiro <takano32@gmail.com>,
 linux-mips@vger.kernel.org, deller@gmx.de
Subject: Re: [PATCH v2 1/6] uapi: Fix struct msqid64_ds for big-endian
 architectures
Message-ID: <20261217131210.0c2167de@pumpkin>
In-Reply-To: <20261216213059.23508-2-deller@kernel.org>
References: <20261216213059.23508-1-deller@kernel.org>
	<20261216213059.23508-2-deller@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 16 Dec 2026 22:30:54 +0100
Helge Deller <deller@kernel.org> wrote:

> From: Helge Deller <deller@gmx.de>
> 
> The comment for the msqid64_ds states that:
> "On big-endian systems, the lower half [the 64-bit time entries] is
> in the wrong place."
> 
> This is wrong and does not reflect the reality.
> Most big endian architectures in the tree have an own copy of this struct and
> store the 64-bit value at the correct place (high/low layout).
> 
> Drop this wrong statement.
> In addition, add the implementation for 32-bit big-endian targets, so that
> upcoming patches can drop the architecture-specific headers and switch to this
> generic header instead.
> 
> Note that this patch does not affect 64-bit architectures since they continue
> to use the 64-bit "long" entries.

Does that mean there is some 'really horrid (tm)' code for compat calls?

David

> 
> Signed-off-by: Helge Deller <deller@gmx.de>
> Cc: Arnd Bergmann <arnd@arndb.de>
> Cc: TAKANO Mitsuhiro <takano32@gmail.com>
> Cc: Andreas Schwab <schwab@linux-m68k.org>
> Cc: Geert Uytterhoeven <geert@linux-m68k.org>
> Cc: linux-mips@vger.kernel.org
> Cc: linuxppc-dev@lists.ozlabs.org
> Cc: linux-parisc@vger.kernel.org
> Cc: sparclinux@vger.kernel.org
> Cc: Chris Zankel <chris@zankel.net>
> Cc: Max Filippov <jcmvbkbc@gmail.com>
> ---
>  include/uapi/asm-generic/msgbuf.h | 17 ++++++++++++-----
>  1 file changed, 12 insertions(+), 5 deletions(-)
> 
> diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
> index 6504d7b741ce..8d496ba5423e 100644
> --- a/include/uapi/asm-generic/msgbuf.h
> +++ b/include/uapi/asm-generic/msgbuf.h
> @@ -11,13 +11,11 @@
>   * Note extra padding because this structure is passed back and forth
>   * between kernel and user space.
>   *
> - * msqid64_ds was originally meant to be architecture specific, but
> - * everyone just ended up making identical copies without specific
> - * optimizations, so we may just as well all use the same one.
> - *
>   * 64 bit architectures use a 64-bit long time field here, while
>   * 32 bit architectures have a pair of unsigned long values.
> - * On big-endian systems, the lower half is in the wrong place.
> + *
> + * Note that powerpc uses the high/low layout for both big-endian
> + * and little-endian userland.
>   *
>   * Pad space is left for:
>   * - 2 miscellaneous 32-bit values
> @@ -29,6 +27,15 @@ struct msqid64_ds {
>  	long		 msg_stime;	/* last msgsnd time */
>  	long		 msg_rtime;	/* last msgrcv time */
>  	long		 msg_ctime;	/* last change time */
> +#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
> +      defined(__PPC__)      || defined(__powerpc__)	|| \
> +      defined(__sparc__)    || defined(__hppa__)
> +	unsigned long	msg_stime_high; /* last msgsnd time */
> +	unsigned long	msg_stime;
> +	unsigned long	msg_rtime_high; /* last msgrcv time */
> +	unsigned long	msg_rtime;
> +	unsigned long	msg_ctime_high; /* last change time */
> +	unsigned long	msg_ctime;
>  #else
>  	unsigned long	msg_stime;	/* last msgsnd time */
>  	unsigned long	msg_stime_high;

