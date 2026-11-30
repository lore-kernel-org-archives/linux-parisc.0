Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.71.208.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003099;
	b=slHqwRUAMeF65eZG+srVL4lK7ynn3ItoFIB4n282+VAvV0OC24ihww4goZ4Q6EXc3tTi
	 7GtCr8Db/e0Lz0LLh1PP+Cgibylm2dmE2YubI4RIhd+I87s1JEjkhp6u+rLJo4IaZlGV8
	 KLNfZw5x1YJldoOJoDa/xJyoYtTGjZVhxxvUNHpPWBvfbo4c+wDlDgeymdgDQ29FieB3V
	 OjUXtRLXwPmQ5x34+8PKyRXffxKvhKufft5ApNtM/1iPu7Qp4kIYZbhKOhEPI+1PDuuGk
	 hAwAw8VgprGGJ9iFrD80sRwDvXZq0gaHh0Xa3RWoUbzq8TnN0dN7Kpv7tt5KqPjgBRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003099;
	h=DMARC-Filter:DKIM-Signature:X-RG-SOPHOS:X-RG-VADE-SC:X-RG-VADE:
	 X-Originating-IP:X-RG-Env-Sender:X-RG-Rigid:X-RazorGate-Vade:
	 X-RazorGate-Vade-Verdict:X-RazorGate-Vade-Classification:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IDpEPejAjrdWagRVxiqZOTwzRZ2PstppZI/ztq1hKnc=;
	b=5NuKJ5T8uu2g6suPoSslz6yLnYfsbmLFUwAX6Waoz4ya2khjI7lg3vW7rBmxrT+DJilP
	 VhCpZtSs1qkxGii9qugRLfkKYqBUVgjw3pbODhteslW03shf6glItg0MoIy098+sNyamC
	 G0SqQFCVfMH809moR4SJOaG9e5nNHFsOrYxqRtGm/Z0QnCuoW9fr2g5q2Lv0w2EV7GZLQ
	 Pjh4Byfcs5/ETv3Q2TvwnwB/oDHqte9G9i9zqzGNGerJBDb3meJ4H4LnhDERPBo7Xs7Vg
	 3W+h0gDVFgFNhXU8pCDhIHGhUUpPvSOhWk2GKYK43eSBbegQUXCJvimoicTjQu+rBSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bell.net;
	spf=pass smtp.mailfrom=bell.net;
	dkim=pass header.d=bell.net header.i=@bell.net header.a=rsa-sha256 header.s=selector1 header.b=0iqajl2p;
	arc=none smtp.remote-ip=209.71.208.12
Received: from cmx-mtlrgo002.bell.net (mta-mtl-002.bell.net [209.71.208.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBF1606A31C
	for <linux-parisc@vger.kernel.org>; Mon, 30 Nov 2026 01:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFBF1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bell.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bell.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bell.net header.i=@bell.net header.a=rsa-sha256 header.s=selector1 header.b=0iqajl2p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bell.net; s=selector1; t=1796003098; 
        bh=IDpEPejAjrdWagRVxiqZOTwzRZ2PstppZI/ztq1hKnc=;
        h=Message-ID:Date:MIME-Version:Subject:To:References:From:In-Reply-To:Content-Type;
        b=0iqajl2pP87QcufiOwmB1MoJm3Ylg20Iy2MDVi+60sNoJfOiimXCrIKemgI++oQ6tGr8tFwyNrICNM9VZ7Ek5w+I6tBtDZk3+eOs2EdGT0cOAtiqB5h70AtzxmaMGUufjGS5bN/zYREG4T4PJUahrXfv0hbGSK3ZUWNGR2Us78dMd+IXU/lO1bUn8PzygKMDRjAZBduYlzxJhcTFbWRSR/w4svcRmWqb73AJ5ufiUJGwFgHSu0a9MBkin1iP+FQMq2AnqIAaOzmFsUYUim/BQiM0V3VyeHM3x7t0xRGyuzYEux09t1S/EQ/Qx6A1wqPhGvU797I99cSo3wOpQ0nvzA==
X-RG-SOPHOS: Clean
X-RG-VADE-SC: 0
X-RG-VADE: Clean
X-RG-Env-Sender: dave.anglin@bell.net
X-RG-Rigid: 6ADAFE9202A21BDF
X-RazorGate-Vade: dmFkZTGQysYuKSarjcCIVMJBUMOZg3Q1SZ5p9R/+RO7ccrVkEtPo8P8LPDunsrT0637T744ZnmAt0H2Bs/p3UEV5a8GcgJeFVWZE/OeMS3mUE/lSMHxvrRq0H6f5g3DS5damqffpzRpfRK2fFArDTFGuQTznX18XDJGbp80AD/hHaice9nSVeD505N15PqA6TkWATsQ7qt+exvesxzxMJDMgOFeN0UjWbBscEMIKsO9iT8b+s7VRgviE/puvcZFA6tu1oaNlHZWOxtOKK7yjywF8XlAGhdOB4BpXraCMDMwBdAtEDDMHnmj5kwhje6ajctqJFtz+3b7jUpe2CBZqP10iJoh8gYUV6XEkncShWRK5YP9kJ0SL0QwO3HP8S8dFT531qbl63UYUd3BR3ExQvUsqt0ipaoMcv5vhRujpAkQzsQQRrsL+Ao5VpBG4czK8YgWAhQRYcdseXYXc7RJCVmouREoe1shAYivpBQcc8mOijo8Ko5mCa8LjJXaI/nz+Yz5MTtNj0/8NzhoU2TLCxmBfbNKq/I48vRW0WPMEL9zJofkY92qOuToG7ByL3hVqw/abxqKqqtWlAmLYJZASnrEENnFadgvbaAXLch8xbuLYtOBjNNvb8FJqt2v5pczwEuacLPKzHyE9lCO3vN03qFxa5u72tG0iAQTGRYVVxYogrus35Q
X-RazorGate-Vade-Verdict: clean 0
X-RazorGate-Vade-Classification: clean
Received: from [192.168.2.49] (70.52.161.120) by cmx-mtlrgo002.bell.net (authenticated as dave.anglin@bell.net)
        id 6ADAFE9202A21BDF; Sun, 29 Nov 2026 20:44:51 -0500
Message-ID: <a57a5e11-8783-4c48-8473-1ad93063c6f8@bell.net>
Date: Sun, 29 Nov 2026 20:44:51 -0500
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [SPAM] [PATCH] parisc: Mark cr16 clocksource unstable on SMP
 again
To: linux-parisc@vger.kernel.org
References: <20261126-parisc-cr16-smp-v1-1-fb8e1f730eca@gmail.com>
From: John David Anglin <dave.anglin@bell.net>
Content-Language: en-US
Autocrypt: addr=dave.anglin@bell.net; keydata=
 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
 T70V9SSrl2hiw38vRzsl
In-Reply-To: <20261126-parisc-cr16-smp-v1-1-fb8e1f730eca@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

Did you check whether ntp syncs with this change?

dave@mx3210:~/gnu/gcc/gcc$ ntpq
ntpq> peers
     remote           refid      st t when poll reach   delay   offset   jitter
===============================================================================
 time.nrc.ca     132.246.11.233   2 u   10   64    1  16.9890 322.8841 415.8595
 time.cloudflare 10.70.8.36       3 u   10   64    1   3.9136 323.0037 422.1554
 time.cloudflare 10.70.8.36       3 u    9   64    1   3.9537 750.5569 411.6891
 ntp2.torix.ca   .PTP0.           1 u    8   64    1  23.8445 748.7844 294.9728
 zero.gotroot.ca 38.39.162.140    2 u    7   64    1  58.8008 758.6313 266.1229
ntpq> quit

Dave

On 2026-11-26 9:38 p.m., Matt Turner wrote:
> Commit 340233dcc016 ("parisc: Mark cr16 clock unstable on all SMP
> machines") stopped the kernel from using cr16 as its clocksource on SMP,
> because the cr16 interval timers of different CPUs are not synchronized.
> Commit b5ff52be8913 ("parisc: Convert to generic clockevents") moved the
> clocksource registration into time_init() and dropped that check, so
> SMP machines use cr16 for timekeeping again.
> 
> On a C8000 with two PA-8900s, the cr16 timers of all four CPUs differ,
> by 0.5 seconds between the cores of one processor and by almost 3
> seconds across processors. With cr16 as the clocksource, time jumps
> backwards whenever a task moves to another CPU, and systemd-journald
> keeps rotating its journal with "Time jumped backwards".
> 
> Register the clocksource from a device_initcall() again, once the
> secondary CPUs are online, and mark it unstable on SMP as before.
> 
> Fixes: b5ff52be8913 ("parisc: Convert to generic clockevents")
> Cc: stable@vger.kernel.org # v6.12+
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>  arch/parisc/kernel/time.c | 22 +++++++++++++++++++---
>  1 file changed, 19 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/parisc/kernel/time.c b/arch/parisc/kernel/time.c
> index 71c9d5426995..c14fb9002cdd 100644
> --- a/arch/parisc/kernel/time.c
> +++ b/arch/parisc/kernel/time.c
> @@ -229,7 +229,23 @@ void __init time_init(void)
>  
>  	/* check for free-running 64-bit platform counter */
>  	parisc_find_64bit_counter();
> -
> -	/* register at clocksource framework */
> -	clocksource_register_hz(&clocksource_cr16, cr16_clock_freq);
>  }
> +
> +/*
> + * Registered once the secondary CPUs are up: time_init() runs before that,
> + * when num_online_cpus() is still 1.
> + */
> +static int __init init_cr16_clocksource(void)
> +{
> +	/* The cr16 interval timers are not synchronized across CPUs. */
> +	if (num_online_cpus() > 1 && !running_on_qemu) {
> +		clocksource_cr16.name = "cr16_unstable";
> +		clocksource_cr16.flags = CLOCK_SOURCE_UNSTABLE;
> +		clocksource_cr16.rating = 0;
> +	}
> +
> +	clocksource_register_hz(&clocksource_cr16, cr16_clock_freq);
> +
> +	return 0;
> +}
> +device_initcall(init_cr16_clocksource);
> 
> ---
> base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
> change-id: 20261126-parisc-cr16-smp-c6327c4c178e
> 
> Best regards,
> --  
> Matt Turner <mattst88@gmail.com>


-- 
John David Anglin  dave.anglin@bell.net
