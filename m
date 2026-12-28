Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486352;
	b=Wb8QzniI+Mbm8Bajfls0JwwlsWLcJrA1Eq4p67oyo6cIc9GrfRD/wQ8/tVE36axudOsV
	 sl2gxDB+956WFms/K55vmnbH/n/d1fDRElZRRevqpRyRCC+OXr+9cNHJqF54X2rD0Opkz
	 r1afaYFenhDqpMJoU1ldw0kNFCdRjvI+ym2aThgdZxh1bXnROwOx50vGe5zjRAls8kFzY
	 URsiXoeH7jl2zkGz7V5NCu/XfmEZFOZZ1TLv1XM6vdojHVw42Lf9uJa9J9bFEuUL2SLWy
	 oF14ZDv1rDyXJ1Qw5fI8WAtv5AICA3NSU23yKzUptuw3CCUVyPuPKoCAdU20s+GGauQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486352;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=3mikj2ulh4WBuHgDJG3XJsqTIULEMVSQ7oFVW+8Dcbk=;
	b=mYchbmBJce5GZpzomLxyXfVR3cIhH9O1cSFDL7ElagasY8fhIoq2K8hyRBEW0nmhPH7c
	 bV+C39cjn/R2ZI0dLb5LVDgB9+nQijDLd4ify34qo4076IDVCYaZElhQIqjT/uuqSX5vK
	 A6SW+hkkKbt3On+UaWcTc4xlzL55MTDCf6DPrprxkWFA+N3cia6X0uteyFnHSsHyP1FuZ
	 e19L3EJi1xJQgm9KvDByEfQwCqLFsw0FQH9eIt/adx8ZWBE0LkAexUDcG/QaQCInYi+t1
	 og79rwHC+OzumsP9n+J92DT6/8EUfkLX9DoqPr+Z9OWdIyGoet2ChmyxkVdU2cJIwGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnoV7CA+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6FF606A6AE;
	Mon, 28 Dec 2026 19:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnoV7CA+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 486FB1F000DD;
	Mon, 28 Dec 2026 19:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486352;
	bh=3mikj2ulh4WBuHgDJG3XJsqTIULEMVSQ7oFVW+8Dcbk=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=PnoV7CA+MkZdIfmfGV4KSkXxmfOE/M1AqpgmqGIbHV8qPVn8+yPFJVdCoywIJbeYZ
	 XPELFCu3v0cjJqdLrHaRu8uO3N7yHCdiv4qjqWifD5E8iUlh6p1VQ2qPV8dfgRehD3
	 CkixZGtdbw2eE16iv0NhnSf2mFiM/ndLmkb2fGh/kP1DJ3NJ+FZkRLMYPZQsp4mqb0
	 Oq3voyQWTIqofXcZVW8OtJgvbA5Fjcn367cgSEW5wrGz/1IsZr9SSLRrOmbis2c1Ze
	 4cxrEh36roZgYyxT5zOYfEdDI76h5QWZBsY5Y/fM75BwFgf0+fuFdMCIW5M5PztfgJ
	 IRqqlK4NRwNPw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3DDB63931060;
	Mon, 28 Dec 2026 19:32:32 +0000 (UTC)
Subject: Re: [GIT PULL] parisc architecture fixes and updates for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <azF_F4ZdDmrqp4I9@p100>
References: <azF_F4ZdDmrqp4I9@p100>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <azF_F4ZdDmrqp4I9@p100>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/deller/parisc-linux.git tags/parisc-for-7.5-rc1
X-PR-Tracked-Commit-Id: 02702a0c189ee62dce3108402e6567663a6b5e4e
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f4926f2c984cb8a3c6c769eaefe443f1f144c3e0
Message-Id: <179848635100.1943044.3374907682937955056.pr-tracker-bot@kernel.org>
Date: Mon, 28 Dec 2026 19:32:31 +0000
To: Helge Deller <deller@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, linux-parisc@vger.kernel.org, John David Anglin <dave.anglin@bell.net>, Matt Turner <mattst88@gmail.com>
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 27 Dec 2026 22:11:51 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/deller/parisc-linux.git tags/parisc-for-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f4926f2c984cb8a3c6c769eaefe443f1f144c3e0

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
