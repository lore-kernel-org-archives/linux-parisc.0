Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656171;
	b=UaoWkvT5OCfXZoZugoFFFiU/l4cWr2lLTGG1GVMZ+bNqUp/200Ajc+1PFj9JzFgHfOnH
	 ROW2yulE8CGimK9A3tyA6JdR7+QVlXdx+eGwFKjDv7K9dQwGQVxuu79+rhEXFFDGk0VGK
	 aFlLsRxiIbZO8KhjVrKfGree7QqSKKRNtgFk2KhPU3txfbswzoP0YmcaLh5IfpsBUigdA
	 WaNPMZPFabnjaVUEDr+5KyKnUJXkWv0a3Fsid6PKhmozUqoAAwCbyaTOPOZj3ZG9qYMYM
	 yFZUz69kU+OpL5G8RyOmXUF/JS69HYwxZKdNTbS99sKQNlKeDhAq9QINGabf8LF9rYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=AOiSatJIszQVRNnygY3YmCWhLLS0lLzYjdgbPLMBces=;
	b=TXnw2gH8Q97EDLOocVOwJys7riaCatNhlNeLF7q2iBeglculm3AqCEz6LWcoJLTjxxvZ
	 4GuM94khF62cuMITQL1J1E1mzEQCLhTtzOO9zgxYqfTTt5UHhZyTpWd/AeUrRjKlWh8Ir
	 4w0LN9xa4QEKaQm36XElywd8xZNhMof7rT5ShUOhz9qgGTDyWPoIVHxy+8NYCGgSgkCIn
	 wAmjGTJ2VeWOlT6yIDo1MCiPGVx6cB9PZPXTJeLhh7U7DR/rF5OOtmPg7JebTFZsAYMTx
	 1K/MW4IbWQRBCNenIJkL7EVgRVSbbukV3OklziOpKB3TLlO7nMnsQEvJP1IU/8SY39g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X8VSNmkQ;
	arc=none smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA78606A32D
	for <linux-parisc@vger.kernel.org>; Sat, 19 Dec 2026 04:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA78606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X8VSNmkQ
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7dd7b3ba458so934984137.1
        for <linux-parisc@vger.kernel.org>; Fri, 18 Dec 2026 20:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797656170; x=1798260970; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AOiSatJIszQVRNnygY3YmCWhLLS0lLzYjdgbPLMBces=;
        b=X8VSNmkQBnO1vMZ9HD3A314QlkMlZ/YmNqzQfHz4fJTuNThlEssCasLiqMPv0lbQMx
         CbVGJ7hYVuAf0tD2G368hR56aU1LrdRNrVAZVjcd5gH1JOn4gcCtn53qBANze1TKQUki
         UGq24FLPJ8kbJySCmS7TDV8ia+fvb/dfr0D2Uq+/ezFzQl0TKxOoDaL4X7S43TLRXtDA
         IS8100NoBKMj0NQRrYKXdIhDb7dNtjSUoYzvRZN9Js93v3U60ym19Yr0G93Ypykblgdl
         HPzzIDjSE979dQ/HBrQaml2CkgENLgfFn6dFE6u/fLqmWO8pvUh5IzyGx1vsgcPRTXz0
         NjWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797656170; x=1798260970;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AOiSatJIszQVRNnygY3YmCWhLLS0lLzYjdgbPLMBces=;
        b=oijHOfiqKD7DNQydPv7hwjYbnASVLwhBmVqO7CxxIAa6g5+LiDONdMxrI9BmI7XgC7
         Q1XaGr44Oun2WYMbyznRR95Q8cnfCRRClFdx/e82aK2W6jSBLghpthoY8meqFdT3yYYQ
         SeKPmEblx5quKssyLiKk7JoBMHyIdcDHdr6pKcQbArz3O/4XtcOj2OL3RmaioDyfz21Y
         DDnZcEVR9rnPFvyauS4HzIuCNq5aDpE92Sfk5aUIzYzvN/XxIX2sXhbqS7eH+GmHU9VX
         OJCCkFWeZD7qgdaVjw50PW/Qow9KIpLbXgNtdbcv9yx0niQEXSSKLS9YLd9r8/T7p7gB
         PMBQ==
X-Forwarded-Encrypted: i=1; AL+hErGLmmrKAU4wHwkZLv095vhA5gdy/CYOL4ZrM7nAXuXtEhJHCdm8Ttfd8sWXReBR6GJ4mf2n3JMFKD0yygc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkiZboLdRhRjzV4Y4ksSYE/LvXTD117l9c+AMkN2BMT8oG3vwS
	FujsvR911YN1OVQw7Li5YDZXjLS2HSDix2loYS43x053Kcp/oOfYr0sx
X-Gm-Gg: AZFdTZdCZsa4/pDtomIaaCm5eMWirG86/06wqS4u4fc5He14VSEIMGb+Ol/nrmizeif
	QqSWZ/luXiMndUo37AtvultjGxSbbe054WxceSDTZF/iFzuJIXuvEUh3nLZy/NKM/Pfpa1AzmF9
	TLr3ynTnUzaHPn8glVENcJFGDfhl73D40LwhXjKsy9mjPHXMiH1hc3/5om9RZkzEgyxX73/VGPL
	x5wvXHMtOr0JNaSAPANnZY1zL3tokyPPLd8p8xXzqpr72krcknFN4iaB58ZpWrRZ9h7Md5XDoEf
	G4Wk21qIKkSp6UrEeOmVYNm8QR0H5FqdXsm1HsVHwNppj7gV1BUvkBWcDZFuJucQI8eGJZ/D5mW
	XLXfgAINR2dVoTtjL1DbTSIIklf8OD9/R9bscl9mgfj2/itemmtyzxz2FmUwzokgk3BOLzmLGnE
	4TWp1hn+dbY8+qMEYLhptukfK+ytLt9uxJRzIFrR5D6vPoAjs7sQZSLsgu9MuLsZnLno9AvViNs
	kM8ytZLvaynfdz3p1hDfb+pV9pvb6AwTgYm6fOY4Q5BJAvkt5ksZiasFDtDJfWzVrhj8kx7Xle5
	QZzBWL74UZfNm0zsu+xAadJOeveXyS55KoXELzRaA5jnSi1T7vJjqRtR27YeLhqWzswhSOVPTGN
	+1zliwugBKh7X7NdgA5wjeNqVJ+rJPoXDbP7GHP2ECELMEr2VUxNuSfsQV5e58c3GtkQgBwMe/T
	Vp
X-Received: by 2002:a05:6102:50a6:b0:7db:383a:a9b5 with SMTP id ada2fe7eead31-7dd8afac63cmr561855137.11.1797656170280;
        Fri, 18 Dec 2026 20:56:10 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359285475sm182249241.12.2026.12.18.20.56.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:56:09 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 20:56:06 -0800
Message-Id: <DNOFXE88JYT1.3JP5J0402DNCL@gmail.com>
Cc: <bpf@vger.kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "John Fastabend"
 <john.fastabend@gmail.com>, "Maciej Fijalkowski"
 <maciej.fijalkowski@intel.com>, "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>, "Helge Deller" <deller@gmx.de>,
 <linux-parisc@vger.kernel.org>, "Langston Barrett"
 <langston.barrett@gmail.com>
Subject: Re: [PATCH bpf-next v7 1/2] bpf: Size the tail call frame when
 selecting the runtime
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <langston@galois.com>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
In-Reply-To: <20261218212936.2353958-2-langston@galois.com>
References: <20261218212936.2353958-1-langston@galois.com> <20261218212936.2353958-2-langston@galois.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 18, 2026 at 01:29 PM Langston Barrett <langston@galois.com> wrote:
> This affects kernels built with the interpreter, i.e. with
> CONFIG_BPF_JIT_ALWAYS_ON=n, when net.core.bpf_jit_enable=0, when the
> JIT fails, or on architectures without a JIT, and kernels using the
> x86_32, arm32 or sparc64 JIT. Loading the programs generally requires

Applied patch 1. Thanks.

I bet you did zero testing on powerpc and just send AI slop as-is.
Pls don't do it next time.

