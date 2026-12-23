Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005788;
	b=l7w5NdrCUXCet0MYiQxnlK4CO5rww+bbzmct49Qjc2Cx4tDFANIISaw1oBW7oCJOdx9e
	 j+8rWC8uZZsY4o4pQWq2UtEPiLhb9SK+8CYLjlPVCb7uxxaLFtlRvNUu+NQpQcarw2Xpi
	 yqG6HVegTlpFybpaDcof1WYicq9CpZNA+2xY8vWu/9xtlzsMu4FL+A4H2mQ2K/LfjXx7t
	 TR6YG1/ETlqIa+i21xRJiBce/gVM9KBeVo07Zlmum3bbY4zRJN1SmG4QhpOWqKuFBNcPp
	 llr2dZLbxmCYPNTq229OX2v4tiQuSP+iFpZlnPLDUCW8jFUNl2LRLpxNBdKcNQE4Tmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=3E97JptQn0d0Y3U2MDSKAUduKbcZHqm3yYZqjIgssTw=;
	b=DIht01gsjpDFwDgzmwna55I0iCVV7CcTpdspDm/ZeUSIYkXZPkitz5GsrxqR5nX+GeVW
	 zzqXXEFM+mCLPWIVJ40ab7nTkCkQtTyYrs+0Ev0RtyEre4do+qC0umHIeJD4wgc0vq0Eu
	 Ct983/H7nIGFhYRwezxHO7+JCO7aupyCzvSxQxnU+D4/SMYwIyvFnD9S0HFGnBBKTR2Pk
	 vBRNpIjZJbPpzSmQocJuDPuY/28cazEl0xxLABfrqhfIqzJLScFP2FK8u3hwP7a7mKK5j
	 dlyDj3G3nnoYe8njZGzZ+zS7mkpV31ygnzj22x/KYzSC3lgJzkpIsEkYI+jSkfqbp5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AXOWNSMG;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCD8606A333
	for <linux-parisc@vger.kernel.org>; Wed, 23 Dec 2026 06:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBCD8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AXOWNSMG
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f1cecbcc5dso520807e0c.0
        for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 22:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005787; x=1798610587; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3E97JptQn0d0Y3U2MDSKAUduKbcZHqm3yYZqjIgssTw=;
        b=AXOWNSMGp6UaxNtcnyiXJoG+ziubkgDXCrtjmXGf93exUGuYX57+67kzXG4kpahmRW
         S/+MdBjFUr8ZGmP3ROc6tWnG2BZs3w+SzCxUni4DAp/k67ky2+qz2eDTHL9ADRgBd0fB
         E2n2Ff+HeQ4M5q1Rb4waSYFQCrnxcC/D7LngdYWBeLsozE5vkEWck4CoRNtc3mta4DOt
         m0nkI9dR2XKio4v2+lhrKFqXmsDgARE8oCt15bsnyYFJFP0zsx30i5vUPurP23ODwCxM
         Wp5eYQjRm58+iQ+ZS4G9upL+78cuLUMsO+5Fr02FW16srafDxTO2fmDQylddqmQEU8mj
         kpEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005787; x=1798610587;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3E97JptQn0d0Y3U2MDSKAUduKbcZHqm3yYZqjIgssTw=;
        b=fZ240luZaanCypB+2j1EHN2x3f1RO5X8Owb1FTWdFNrW6GZd9OoTvw9vpVw75139VM
         fHTQ/Dlu3tRPNobxjRJcs8OrMPzZa4sPCy9Mk3QT3wv2XQ5LnPOBLze4CTpiYIN9u8JG
         wz7+JGzEQc8NHqUehVfrQCNVTiqRHPFqlPgYKUHQ6+uBsyvv2iIjaLDMvPxvEXk5G0Ft
         SVNiOUKXqqckPF6FjUpGbbPGYlYOZUkqxp7uRiY2BQTHz2GoKsM9VXBnB0rc5CQuRZlp
         E1/dxi2jowYqzkSnsLhlzBEH1Yjo9GO0s65DH7bPAwr4dQRAy3ZSGuBPO3EimCu/b2Bo
         un3g==
X-Forwarded-Encrypted: i=1; AL+hErFg/VdhHT7GneiZIeH+0BHzbgCStnuKqJKCHOOrSsZEm0r3swAViDPBv8rfXSQQlrGj/He2/28gKz61dJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqh5bMGSzFSf802E0pBd95TLJbQqphzySb0bHza8B5hUkn67eE
	vAWQrVpoG6kxXwPvu4rsYzzB8ZNAgPONUdKrtm7oE532gZngvNzLfXeP
X-Gm-Gg: AZFdTZeSnvcA+jWbfY9xH+bmF2fdvrHrzwf8n0njXxOvN2SWJ1gz201UaQHD2gSO6Yp
	Quk0zX2KkqMVN2hfnq9zIPzzq58yObdtPB3I42+OOXcA3OmSicfRAqoKUwo2wV55+CZ+nMJZw5B
	0qxBj22+yyD7U/m6j+LhqCQ3s0AIJetVBLUI1s1VA3PsrjFxuD/fPtmC+FuFSzTMhM1UKjV3CT0
	aGuPtwRUqZbKxugMPz9gAcjpppE3EPsfpyIGwDNGMuif5FcsiKBgfmy7sZKSNXD6jvAo9dIOht3
	Z91m29GURpVSBqHXNzmttp8Rl00F9eGdeZyviBkKobVWpsFYt45vJoWIBZmwOIwnUNgRJO2pQBO
	e7Mg9U0UUg70OkwktL1arbYPzVEUSMiTConTi7uvxSOJawQ5GNTY1EBv3LLO1i3Y+7ZiNg0gaYD
	PpvgfEMyXY8hkpMhKnOagliUMg0UvCTTYb2jyGMJuARbtk0W4tqo5RsVUUs/NUjYNjU99fHwq9i
	gcB0Gv35NNSlLBBxA8ublbhjElSWpM1m8gGqfjBfWoVvoroY1YeDPxDxXeYdLoDrZieWgK5V166
	q8dCwX0ywW7KP7Ic1/+MDV6gzNAZFCgExxGb6XbBZSbwIM8NFIiIDDfKdW13t2vxkHXxx0kdC96
	f+drIg6h/ONyAyATOfr5orpVJiiGTuO3HwXFlQ+YqDt6z44rkqi3Nir54OEfJJZNn9Dwb45genR
	7IvHasv2QZfmUyxQF+9Sc=
X-Received: by 2002:a05:6122:8b06:b0:5ea:dbae:3cb1 with SMTP id 71dfb90a1353d-5f1f4bfdeb5mr1382766e0c.19.1798005786516;
        Tue, 22 Dec 2026 22:03:06 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d902913esm3675946e0c.10.2026.12.22.22.03.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:03:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 22:03:03 -0800
Message-Id: <DNRVUU3LBF4H.1MQQWXQUOUR71@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "James E.J. Bottomley"
 <James.Bottomley@hansenpartnership.com>, "Helge Deller" <deller@gmx.de>,
 "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, <bpf@vger.kernel.org>,
 <linux-parisc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH RESEND bpf-next 0/2] bpf, parisc: Add support for
 BPF_MOVSX in the JITs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nicholas Dudar" <main.kalliope@gmail.com>
In-Reply-To: <CAJZwKkhAnb-bThtTRV1HjEmS+rmVi3X4tOmtgBCmynJfY_BNMw@mail.gmail.com>
References: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com> <DNROY9S7E74R.3OTQO0H6W9ZWK@gmail.com> <CAJZwKkhAnb-bThtTRV1HjEmS+rmVi3X4tOmtgBCmynJfY_BNMw@mail.gmail.com>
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

On Tue, Dec 22, 2026 at 07:40 PM Nicholas Dudar <main.kalliope@gmail.com> wrote:
> Done on bpf-next 204d9a62039b. Both patches apply there unchanged.

> movsx is the only subtest whose result changes, on both kernels.

Thanks for retesting.
I'll wait for Helge's ack.
