Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975400;
	b=5tKOL23Dg1rKe6iG9f8/STCUP/VWrOcQbwGHV95/DEU/jaVWghxvB6uG5tEoeFspiQM1
	 SSTNIEej/Noq+6lyZtir5tsWuaOKjjA/kszf5VWgQvhn11WS1emsHLum82Iy/GG1Qyk3s
	 2Cln6hHnk9ssR0xlm51coRWeIbBi00csMZLLK226BsAOYpBKVlwF6RdQFqTAIUspJi7Fw
	 50n6qhEOPuDo4/Y/yobbLSAY1LVBrXor19XT39obU0MQGVarqmoH0cU1dD5Z0+rc32OPg
	 /HZyQdlheHc+pny8xAV7KYgQp7flREfAySjD5on9Of4942Z0POIF9slYsbwiz7A0J0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JdxzvIfnFG7HwZmFRDoj1105kh+UKHxrTZA1+MM4ZGY=;
	b=bp9HqXdeOb34Z66XqeXCPjOTZPDZBBXyIEyUUca3/ogfGAr+8SOOvu98pTcGE6UuGB+W
	 lEZl6kRmfmvMKCRx/oCTIe8hQ3G/hiV6XAmeC2CAXjNsNc2AaaPcKv6VLV8cIgpn08KdW
	 p7LCE/k7XhEzWTJkNWzIlknPZUdiuu4RKaoh+luRtQzBijdcbBPvq8H4gL19YpYZLjWYh
	 irStBwvRVLssu87M3LkFiEwbif/RODu9TzNbM6FSYPL48eQ5ceeSAwsuzKRHGJarXjtcj
	 9yR4TfQ4s3l459iS/xrra+MD0it/jzqkONNV7uti75INE5IbcurAroi1u+AxEwKcTVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nw0ivLiY;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33591606A334
	for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 21:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33591606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nw0ivLiY
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efb90d8790so784837f8f.0
        for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 13:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797975398; x=1798580198; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JdxzvIfnFG7HwZmFRDoj1105kh+UKHxrTZA1+MM4ZGY=;
        b=Nw0ivLiYtxZXjSS9uzVxclG0GC/oexQ9mgU6qfmLrpQ6rKxOMhK9Xfm7fBdLGJ1nAv
         TltBLXyqDBLSzCokKoajmCVxIoyuaMXhrly9DB49a4G7BsPr/oFa0ZKFBrM4XvYjfIL3
         enTr+PfZ17OPigZNOVkH3CLUVl+1fv5JtPvBhE7GsQ0WFaTnrRvuxDoZSm8hYMV5tqjm
         0S7cGA/NogIfkMWaDU6XdM+2EZHHgzLjkMpODUBxH2SY1XdY83bj7sa2zc9yWKDBoXSu
         6xi+57G76fDJjTt1bjflx/pIcqDNUZWqRtIHdxbhmHYCU1z6ouqRTOsPstooJV88vKxA
         nCGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975398; x=1798580198;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JdxzvIfnFG7HwZmFRDoj1105kh+UKHxrTZA1+MM4ZGY=;
        b=V7P7jiXHH2SgijexzlQQTwenweki68tjtwy9bMT1uxfoyjGna2s23A06n7yuMkIDFX
         tN19FUSyl2QWAwrgimuDP86e0oMRdjYCrwSXx76h394cVN/iDxK8j1mw+R0ZNmmVZ+Ia
         tIBAyKJVWs0r5dymOfYQvNRVcBugTnJhluByfdAkStJkyBsNNpV1mOpVVrWDTrkVBpcF
         6ZevQRrFkpQ0FNND6NoMCaoQxE4A427/Wf2d2zFCFYGz7AhMDl+EVPd0P0DX9RYHb/wk
         bcrKHCV1K26bESEQUdlVfx0FTLGqYTbycdFqmZ70y4GndD0NUEOQ99ie0r+UHMpzp22W
         CNJw==
X-Forwarded-Encrypted: i=1; AL+hErEOj61nKqIhI/ggMmlf52gE9yNJjzYbYZRis3p7GoeKIGBCiNDQuUZCmlHmVKwvhL2+TmITNL5QmFPSPpw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgTZ5+nsI6o4p5GhJWTIkWzE9J04Xpz2kqsBe+xJ+inH2k3zkQ
	sIEn0KSbvfootiZimbXNkwOuoup/K81M7UG2CAix7SvYVFuWbA6M2qRp
X-Gm-Gg: AZFdTZfIs7RXWSiyIYbe/TloeJDD4948wQMWUomS/uvH6ciVkKZHUalFJnzgFMxQWNk
	8X0jobtAqPTyihxAeaeYdvbWpbeaW4GBK+y6xMMqVxja4QXK6i8SGOmuiqLDMgIkWw5gM1ncGx9
	YDMHcwcuatpUqDDIRC0/tjRhqTq2PDYm3pwKZxfxrVWcpOyZEy2u7+fIvO0ejDwcmLjOh1ml0JV
	ziUkA4iXzML+ypeHjEGSmq9G5AvNb3TpmxlLU4Ha5TcXNAGXASaSyGFbRsf3p/Ijgv3YaDAE+tv
	aMoUdJ8PI5yB63zzO9XD0vI55nslWDI93LgIVe4Zm6YLh7pLYhFdEqP1qiCp4l9SVCTQSVX1mGi
	JfSMhO9lJcY6mKPzQY5jC2YbtzrmuuS3wDUPN6avHQPD8oobcDKNVVYDQ2wvNTUQvbf7FtCq4bG
	ld6cmvl3WcmeZ0tgl0bH8iu2AYr7PZAXFvGZ3I7xbulsmNJAjwmW3I2c42XlHL15rnOy+1wDbEF
	RSVS+8sMZuejs2mfw1KfiMdVvlVi+95AMSBggbalA+r4TyXUhyUxaPkkG6SowsSi61+kJDW2u8o
	ibf/f8ap55NLUpL0BBldNP0K8ZAJnZIOYcKF9HKS42XpNL4yleKRQ3l/HysoyX7iQQvSsTFIzeE
	CaTurdQ==
X-Received: by 2002:a05:6000:43d7:b0:48d:f470:6b3e with SMTP id ffacd0b85a97d-4f00ccb5279mr5802820f8f.13.1797975398354;
        Tue, 22 Dec 2026 13:36:38 -0800 (PST)
Received: from pumpkin (host-92-21-235-9.as13285.net. [92.21.235.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm10595394f8f.34.2026.12.22.13.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:36:38 -0800 (PST)
Date: Tue, 22 Dec 2026 21:36:36 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Helge Deller <deller@kernel.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-mips@vger.kernel.org,
 Andreas Schwab <schwab@linux-m68k.org>, linux-kernel@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?=
 <linux@weissschuh.net>, TAKANO Mitsuhiro <takano32@gmail.com>, Chris Zankel
 <chris@zankel.net>, Arnd Bergmann <arnd@arndb.de>,
 sparclinux@vger.kernel.org, linux-parisc@vger.kernel.org, Max Filippov
 <jcmvbkbc@gmail.com>, Helge Deller <deller@gmx.de>
Subject: Re: [PATCH v5 7/7] x86: Use generic uapi/asm/msgbuf.h header file
Message-ID: <20261222213636.10762774@pumpkin>
In-Reply-To: <20261218130054.3105-8-deller@kernel.org>
References: <20261218130054.3105-1-deller@kernel.org>
	<20261218130054.3105-8-deller@kernel.org>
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

On Fri, 18 Dec 2026 14:00:54 +0100
Helge Deller <deller@kernel.org> wrote:

> From: Helge Deller <deller@gmx.de>
> 
> The generic header can handle x86-32, x86-64 and x32 targets now.

I thought the idea was to leave x32 using its private header until it is
removed.
Then the common header doesn't have to worry about userspace 'long'
being the wrong size?

David


> 
> Signed-off-by: Helge Deller <deller@gmx.de>
> ---
>  arch/x86/include/uapi/asm/msgbuf.h | 35 ------------------------------
>  1 file changed, 35 deletions(-)
>  delete mode 100644 arch/x86/include/uapi/asm/msgbuf.h
> 
> diff --git a/arch/x86/include/uapi/asm/msgbuf.h b/arch/x86/include/uapi/asm/msgbuf.h
> deleted file mode 100644
> index ac83e25bbf37..000000000000
> --- a/arch/x86/include/uapi/asm/msgbuf.h
> +++ /dev/null
> @@ -1,35 +0,0 @@
> -/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
> -#ifndef __ASM_X64_MSGBUF_H
> -#define __ASM_X64_MSGBUF_H
> -
> -#if !defined(__x86_64__) || !defined(__ILP32__)
> -#include <asm-generic/msgbuf.h>
> -#else
> -
> -#include <asm/ipcbuf.h>
> -
> -/*
> - * The msqid64_ds structure for x86 architecture with x32 ABI.
> - *
> - * On x86-32 and x86-64 we can just use the generic definition, but
> - * x32 uses the same binary layout as x86_64, which is different
> - * from other 32-bit architectures.
> - */
> -
> -struct msqid64_ds {
> -	struct ipc64_perm msg_perm;
> -	__kernel_long_t msg_stime;	/* last msgsnd time */
> -	__kernel_long_t msg_rtime;	/* last msgrcv time */
> -	__kernel_long_t msg_ctime;	/* last change time */
> -	__kernel_ulong_t msg_cbytes;	/* current number of bytes on queue */
> -	__kernel_ulong_t msg_qnum;	/* number of messages in queue */
> -	__kernel_ulong_t msg_qbytes;	/* max number of bytes on queue */
> -	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
> -	__kernel_pid_t msg_lrpid;	/* last receive pid */
> -	__kernel_ulong_t __unused4;
> -	__kernel_ulong_t __unused5;
> -};
> -
> -#endif
> -
> -#endif /* __ASM_GENERIC_MSGBUF_H */

