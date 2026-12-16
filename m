Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883ED606A32C
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Zm3KHv+b;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=hvh+khpz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 685B940F06;
	Wed, 16 Dec 2026 10:22:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TReuF0bhREdf; Wed, 16 Dec 2026 10:22:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DBDA340F40
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416550;
	b=Ij5zg4Pfn7ap/RLMCv+ENAS2vc0+In44hDKNwaOGcjyEbVCPD9wh9fmdLhuVmYkyyRLf
	 Y2Atykg+dC+lZA4K3G1NWQ8/ZcWJBaFm1fSsgcqU5AAGhCzo9idyIvqtn6rPiHoHCU1Gm
	 ltwbWRIwLo6nY8KqNmaBMnVLRjYN5UO+X0sxuMzA6WfRYbIPycVTV1HPG8d6uZY4EqW5G
	 bSBNbgYCEzkOMYdFy8lFdXoZRLtlBoGBO9Hi/zBgbrvRKWCcR8ML1uaGaGcOVaHENDewi
	 1Y5Rb7B7Cv6E/Ue9CZe9+zJuzzlx/ELsiamuu6U/08t6TuuS6NlrWJ4qAGH5Vth/X1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416550;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=2A11OCpoH5yl0VM8T7ZXjcAwu+mHi4WilHbriDQuvG0=;
	b=oGsL6t6T/DLUguklboFg7bxdvQz0aTZ4dFm1hcTP2+iHR5On3UESyAhNAxV4G4k/WbZF
	 0X+nxR9EveMoodeCjUCf4mKf4+L0PECdUXUqwu5YvyNg5ZG0Tes603KMNqB/dNw6FldJD
	 9vwzHw8wJBRCvQ+bQcvhNO2vuNiLy+PcU7T345bW4ljMtb0DinZKRGHsMtoN/xHhMbt36
	 fzB138Pir1epWYdiEPWLShSXaMQ/+gyQcGf5iDMlEO3EVSpXmMeWpyoeHCfZkZ36SpLFk
	 qOadryuCn1dNCmR4uX0XlhLMR5cJutimWjCU+eWw9wdF98IZs4XH9XmPrmWpAU6HwxA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=hvh+khpz;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416550;
	bh=2A11OCpoH5yl0VM8T7ZXjcAwu+mHi4WilHbriDQuvG0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Zm3KHv+bJUDDQ8Z8FeOC0jpfxmzjKmP3tkyX1buEThvcOtA8pNif3W3UDCV7PSs4A
	 rhlo/l6ym6lRYt+gL/U1/VAPrRyeUq4HDyuvz/31n+GV92ILfyUXSMWqoaKXaWcNJq
	 lsVbPi7KOlGWaguRU5KwFr1hJVic61vUPBLjgVNosyd+xAhwbPvodiOEhV+wC4ADHt
	 BiRNlGIrReYTHNtq9ojffwhqcsaL8dMs43FS+K9Xw2bwPnFGAJHrNucy0LJFJBOpaS
	 9QvBtI6JXYz0Z4v5BJbJmTpBCHKu17+Usg+mLWc+eLZ/Pye5vKFBxN96mDSd0XEDGT
	 vqJNdFeV3qd3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DBDA340F40;
	Wed, 16 Dec 2026 10:22:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9246A2FB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9043B40F47
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hQJ-OD01w0Xq for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:22:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C305840F40
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::210"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::210; helo=mout-b-210.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=hvh+khpz
Received: from mout-b-210.mailbox.org (mout-b-210.mailbox.org
 [IPv6:2001:67c:2050:102:465::210])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C305840F40
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:28 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jq92n1d59zFqSg;
 Wed, 16 Dec 2026 11:22:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797416545;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=2A11OCpoH5yl0VM8T7ZXjcAwu+mHi4WilHbriDQuvG0=;
 b=hvh+khpzST1ByzP6qQqReIJ3dIkLhIHw028x+ThjDLzgUinxGA5SafcqouQ1TBh7nGcURg
 9UfX27h9rml401Trbekv82+1rE79l2PC57LtZnECnOXKJQ5HDsxB5WBbNuI0bovVbOgxQ1
 oh0jOTxfS9dLKIbItPw5KGNNXOXED5roeHusKERpoPlo1xjBM+feXtrlZiWSTJZ/6nV2b3
 2c92bjTZiGkpTPXTkUrtCLgZAIvu5tzb8WBgCP5P9Au6JMOEwY0fz5IBG88Fy+Ssu7+boG
 zD6ffp4CJryGVwhyYoj9JoOvLzKf3D8MNNZNyavwxHCzCk+Bespq/yh2wefxeg==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::202 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Antonio Quartulli <antonio@mandelbit.com>, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 janislacis06@gmail.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 sriram.yagnaraman@ericsson.com, kurt@linutronix.de,
 maciej.fijalkowski@intel.com, hkallweit1@gmail.com, joe@dama.to,
 rafael@kernel.org, sven.auhagen@voleatech.de, netdev@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 bpf@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v8 5/6] igb: resume the device before changing XDP or
 XSK settings
Date: Wed, 16 Dec 2026 11:21:58 +0100
Message-ID: <20261216102200.2576340-8-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179726492279.3136.16286847411072227958@kernel.org>
References: <20261210153450.1913294-6-antonio@mandelbit.com>
 <179726492279.3136.16286847411072227958@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jq92n1d59zFqSg
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Does "opened it twice" describe the whole pre-patch impact? This patch is
> Cc: stable, and the actual consequences look worse than that.

The v9 message describes it.

> This isn't a bug introduced by this patch, but what happens when the
> igb_open() at the end of igb_xdp_setup() fails?

Pre-existing and not specific to resume; it will be fixed separately.

> This is a pre-existing issue, but the commit message says PCI error
> recovery isn't changed, and the desc-based checks can't tell that state
> apart from a live device. Can the same napi_disable() hang still happen
> during recovery?

Right, PCI error recovery is pre-existing and left as it was; it will be
fixed separately with the other XSK queue issues.

pw-bot: cr
