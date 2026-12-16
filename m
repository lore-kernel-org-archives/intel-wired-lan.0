Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33272606A6AD
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=bei1QRwh;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Dx+lqvxw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 171A980FBC;
	Wed, 16 Dec 2026 10:22:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6R7CeywtX2kY; Wed, 16 Dec 2026 10:22:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 572138108A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416547;
	b=s6RwGQYWhCcjIfBzQ/L7s5Q8Vi1LOtZsA2/YFXq3DUPVKCtBrFY7V0DN1fVIcOZ2GSsO
	 CYKlKu0eTNw4SYeittJcKw7jOpgftaF4NRiOLd9fAOM6129RIfxTb/5NOwwul6zrxfgif
	 hrw37zP1mGhAN6o2rTawtj5rWtwhWQ5DuBcI+6z2+IxJ+sMbrXcx846Vzvti7+Bw9uukc
	 /fPpCa4iVD6dGnHbk/E+10qSQ+hmiRN5pWH2x1t74Gh0miHh66c/Jr6wf29E2o2Sx0XBB
	 Es/JnEfshYL5wb8BuHd0OrjLhvYGrVewW11mc2jSyf37lBKaKK10wkGEB1wIzKefYJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416547;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=TOBc851KouRXP+5CNXXZPHrfAzKSoBqXffA7GFK1aDY=;
	b=SNwwrVwzwjHckNhG+xg7wz1OHfJUwhCqvB5YsyR61L9KcC6lB2kaFMP6dgranHLYaLlx
	 PdJ7FPzDe9xqJpiJlVgzROqqh8l+1F1nMnlJDfJO8VIZ0EYglIeSf4qJQiYCJjnCygFlb
	 T/352HMnWgn8vohEKZJGtA7XVVaDEz7ZI3OzqONevVS//QUXJggsQX3i1uAN0Go8s7FHM
	 k+T4WeAzNpqR8OurVebUTSepRiTGiibNMM3XgUhFOx51Jlhohkb7ubpw7l5YqUnhYCwWG
	 /z00Kim2T1rXA09bOa32AypJ2r6Xd6R80ddrVRiElx4b2ouYfojdAEwyPg0M8hktPnA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416547;
	bh=TOBc851KouRXP+5CNXXZPHrfAzKSoBqXffA7GFK1aDY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bei1QRwhQU437zVS8Ep6jxn1zuCJuWwLjLUruyCiimQ28nW7xiXLgLfkIX7QbPlgz
	 rzSBMyB6JwNjxRy7cTDJMx4XLjtkBQyuJeQc1vaEuWQVbEUG7z93fNDQQ9DOi5fIBI
	 fiej2qIg60n5yDS+DdRZyUBOAus/G8fq41TklhDKQUlxrHnx/AymIcP4LjmpxtAGOq
	 Uihg62q6RtLplxdhrgsWbzBV80R89SDh/qx9OLS/84EwACfXva+FjPRKmYjBeOrOEx
	 goly8CzFiPGggzGGFKJMG2pjaJZe5YROM1JOOmAupSf8O7n0KXWwyRiMEmPyvh4TiS
	 HKYIMKHD3rLfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 572138108A;
	Wed, 16 Dec 2026 10:22:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id F2A74111
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E44B160E53
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AY6qluaNrlws for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:22:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1AFD760DE0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::202"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::202; helo=mout-b-202.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=Dx+lqvxw
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org
 [IPv6:2001:67c:2050:102:465::202])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1AFD760DE0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:24 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jq92j5H6RzKn31;
 Wed, 16 Dec 2026 11:22:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797416541;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=TOBc851KouRXP+5CNXXZPHrfAzKSoBqXffA7GFK1aDY=;
 b=Dx+lqvxwaIj84bXofeujnetcTTpxE50VdEu+inJd58gWBqcAcqLaT/hnQjUOMEc0QPDYR6
 9p7rMJ05RnkH1mshDO+UQQMjZgCxeB3aPFGwKNXZfUP/CV1h8txX0FwRk7Sqa7ksJl+Yk+
 8+ZvEIaBEgTIZdhChO8FDszNxNa6/Z/j8ubrn8tbkJNlKYTz8sAJWlhVdw/EM6QTyJPVkE
 rT2fduY9X4//UC9UkIb2C8f1W0ppDzFYaRwwOFK+Wa1/SPoSYGYnEq14O3492MBxvcKLSd
 evQd25FfvNywbhekM9t1vk7x02OSMYmzO3Mc1gkqrW5dweON2YTrf67wN3mUPg==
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
Subject: Re: [PATCH net v8 4/6] igb: keep the stack's Rx queues that still
 have an XSK pool
Date: Wed, 16 Dec 2026 11:21:56 +0100
Message-ID: <20261216102200.2576340-6-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179726492077.3136.16885153671533017453@kernel.org>
References: <20261210153450.1913294-5-antonio@mandelbit.com>
 <179726492077.3136.16885153671533017453@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jq92j5H6RzKn31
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

> This isn't a bug, but igb_set_real_num_queues() tells zero-copy pools
> apart from copy-mode ones by reading pool->umem->zc. struct xdp_umem is
> defined in include/net/xdp_sock.h with the AF_XDP internals. As far as
> I can see, no other driver under drivers/net/ dereferences umem->zc
> directly.

Changed to pool->dev in v9.

> This isn't a bug in the series as posted, but should the commit message
> name its prerequisite?

The v9 message names the patches it needs.

> This isn't a bug, but this comment says Rx queues that still have any
> XSK pool are kept. igb_set_real_num_queues() only keeps a queue when the
> pool is zero-copy:

Fixed in v9.
