Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699130;
	b=sDXEZE60axN25CtqooFAWC75kkZ4iC2dhpB8yygKco/EtXx1lW5H22vhDcHlhewt6yp+
	 3pn+TBF6WBLTQyVM3M35lvMMAAlBeSFtosgSx/LaICZRH1LereiXIL7eR97kobV/FHXc6
	 EkK4zPY+gWiuPtieOEPMvnJT/lXZl2Z2n3RjmtPX8FRwiXyXeKeDA7A65trun6S2IuY1T
	 28zDnvlbElOXd3VgsLEld0xnDc79LLTrJGWYJlQYgB9KgdtpPUP+Tb0VdNXBjoBbzLNSj
	 shWUDeU3qZmkEWFrRfBGe0jc8plzsfT7M8d+Y8ukLGJuarA68LMtylF2hdAiU7VXpPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=BDjqzLq8fKnEU600dtQv/KhyLZ7zam+wLYAmAcfkpTk=;
	b=lgFgsS3HGAFxtZz8NZcQ1PzyZ94sHxECYpg9qSjDMYYICf9ruLgigH/dK5VOFFuiLLU1
	 od5lw9q7XqX0AkeVL3/PMtC2eSetwqNfqDw3TYFfmqGOpvBXE+288t4bWkeix7AakKMBg
	 XzmbkfIpMZ4XZ78JON8uM7/bxvJyyCb6Mqk7Ur3KEcphH14dNGlkdMvVnDPEVLsVfMgNx
	 ZucvZyXtn7ApcbxYegjFcnIF9aKwF8Tiz+dhkl/NDeKKqOCCLZbVTN/mu6B+0EF37la7/
	 1S3r8u8kiutorPR7MtcmTO4YLGLbRHSEAIhoQsW8aL4Vg5J7Ki5LT/nJhBkfTzI4ozA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKjYJ8Dp;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C565D606A32F
	for <linux-parisc@vger.kernel.org>; Sat, 19 Dec 2026 16:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C565D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKjYJ8Dp
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f17c2d9918so1510166e0c.1
        for <linux-parisc@vger.kernel.org>; Sat, 19 Dec 2026 08:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797699129; x=1798303929; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BDjqzLq8fKnEU600dtQv/KhyLZ7zam+wLYAmAcfkpTk=;
        b=DKjYJ8DpuccPCfXXgcobaHngKwzXyx/NvtVKzh78Z7c/Vyy3w093Bf727OMaS1FFb1
         mrYpzSafpv/gKPt7wYsanhS8Yo2EdkoM1bq0NXU691/8SwtRsavkES+Haesv+ZW/q2Tf
         EjewANJJvtcmVnF+lzENTbRQr7J66qj58p0Um2H4OLCal6pUny+/3NNHCdcQyJtoi1uR
         ixBaY2vbO/+34z7wpcypoyPBCNl24hgi0P6zQTG5u60aT/oQxypIpRR/urOML1/5iBsk
         ca8q3g2VXGrCAnCf/xpXQSncYF4Akcwpsppg2dbQtBzIdz6Ruzor+/vTkRgReUxrUPJP
         Pa5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797699129; x=1798303929;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BDjqzLq8fKnEU600dtQv/KhyLZ7zam+wLYAmAcfkpTk=;
        b=PaF1UG3uhJCzCkuyeFBLv4hdnCW/x65FuuLuK3f1b2OXVNYR/OVy/en8LODJcfK6WH
         5sm2ghGZGrPCjJ0pp6PkUMzUvMra9MFUBt4V3La7WMXneIWlofAfx0EPtBeENjJQlpVm
         yMuRFP4YupePZXen5A4SI6eswU3bhfBeqqH+8JXXFMsoTjyKfayexcqxw1ejGFXZ5XMX
         2X+cE1eVSwmJbTc2GpvJd67d1h91sfQVODAvlVVo/2UbXG9Bcq1V6vUUpYOdAOmP6W2J
         lqqrDlkV3MgrEFDfbJfd/N2pppnfyzq5pEegtONnyFHssJIWh+YZfQSdjxZxWfNt9Wy8
         Fdnw==
X-Forwarded-Encrypted: i=1; AL+hErENeChzPcAtE+T3RR2WcjU6hlXp/fpXOIOTnNPUu6xR8JcfwuUVokQJMuDOyoTIf/GGVn0ZlQYPlJ+czYo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFU6FJaLc3ybokIAOZLu8qpGBQIaUVfwr3Qddodu3Aft/0czHFQ
	0jpo/9tSzquMj0mZLtLDEtY3LkdYs/rU+UujcQ4MNR+1BtnbGbE9ByEf
X-Gm-Gg: AZFdTZf4dPshIhyA0tkM2+pUQXDxuwRMYMSm2gIcZFkOXm/24Iv9hwoaE+OuQZWqUOf
	Z3BbS8sCnYadI3DCeW7Vn5QAblUHwd39RGJXpTKFYAVmuANKgH1jIzJNtS6ukxS7blWuhcYEhC3
	GhofTKPOqK8EncPwLYvACCrFHHqhmL89JSO/5KuVM0ZpyDi/Yxqn64Ghos2xhrjbs6wDme5Y2L7
	+I909aTSS53N80DASYsaKW2Uw9s0h44Q7y+EMTwona+L6jPzH6IguKQ1H50Ysww6EETQT8Z3NCP
	kPu+UaBmVfU0sriHL2Mgrf/0IlBslfLIBNWvzCEMHCWdDOc2Yd+Fjzp3XnBqNrgz4tSA8X+INYW
	xhEZ/clnTPlcO17fx1wPJPKdN3D+HzOwzi3PBQiZIJoX+nLKTavLIwF/GWQL3kBJWCh8VIksudR
	ML2pDAQI8YjhuqtsizeDilPJn+JvsJ7ZcVSCXfpPQAhDpBVW3CETsccvj8HS68Kp3tryDG8lFWd
	wwg8RPRcesoRaRegmI4MZf3dVOYH9B/Pjqc0rYjJxFVRmhbrthYGUBlPh6UlSaYcAUGDIrlz6bY
	1484V2xL04/vPPR0L2srqMvOm2JLuYwRAKRLgPOEWVuLsGBdxdAwRxFuvAh+IQTBKX5hFGaLacH
	7vpMYMLmbcf444t6GnEbpkyTnr4qPbt/rp9cGn8E0AEcN75q0TM+P+BY=
X-Received: by 2002:a05:6122:1054:b0:5f0:416c:5bf2 with SMTP id 71dfb90a1353d-5f1d4ba71acmr579759e0c.13.1797699128592;
        Sat, 19 Dec 2026 08:52:08 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9014eb3sm530157e0c.6.2026.12.19.08.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:52:07 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 19 Dec 2026 08:52:05 -0800
Message-Id: <DNOV5LDHHUQC.1ZI8OSY3U6YKK@gmail.com>
Cc: <bpf@vger.kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "John Fastabend"
 <john.fastabend@gmail.com>, "Maciej Fijalkowski"
 <maciej.fijalkowski@intel.com>, "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>, <linux-parisc@vger.kernel.org>,
 "Langston Barrett" <langston.barrett@gmail.com>
Subject: Re: [PATCH bpf-next v7 1/2] bpf: Size the tail call frame when
 selecting the runtime
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Helge Deller" <deller@gmx.de>, <langston@galois.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
In-Reply-To: <0bc95cb4-3894-439f-a03a-e5363a9173eb@gmx.de>
References: <20261218212936.2353958-1-langston@galois.com> <20261218212936.2353958-2-langston@galois.com> <DNOFXE88JYT1.3JP5J0402DNCL@gmail.com> <6dc20064-e5df-451b-9b28-44ac9dbeacea@gmx.de> <DNOUCWVHB52M.320X6PB6RACIG@gmail.com> <0bc95cb4-3894-439f-a03a-e5363a9173eb@gmx.de>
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

On Sat, Dec 19, 2026 at 08:19 AM Helge Deller <deller@gmx.de> wrote:
>>> In this case, I'm really happy to give feedback or do testing if necessary.
>>> All I need is how or what I should test.
>>> On the first sight, Barrets's patch itself could be OK.
>>
>> you did zero testing on the patch and insist on people to take your AI slop?
>> Don't send any more bpf patches then. They will be auto rejected.
>
> Huh? I did not send any patch.
> Can you please read again what I wrote?

Sorry. I confused you with the author. Apologies.
