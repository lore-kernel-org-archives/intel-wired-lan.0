Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5A3606A329
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Y/+9YeqD;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ytT3vdwZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A29098204D;
	Wed, 16 Dec 2026 10:22:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aYziH3Ug-pBG; Wed, 16 Dec 2026 10:22:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1BCB3811E9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416549;
	b=EfAe4iWxF+Abd9yBk1ZLB89ALAlm6j6GBwFz5aPLv0LE8puhIcc9gHnwt1UqBXrDlToK
	 TF9KGsfsemISpK0wCuHvhZRsNzf8CzqfUhXl6O1T9jbVtTu5y2YYGm7ZpKPU+4q8snaeW
	 V4y6tYDNKClu10PrX1He9iBQS6RY8IJ7QOp0iTCDZd2VKNrxTjMYYpsvVh4gZzs1aGkBh
	 n8uQ5KF/wnSjHzhOENSl8pPLZVXnT+rfNRO+6rVucknAkqjlpVhFfsyTns0Rx6NTjs3ln
	 e87k8Tle6D+NLBuE9HSqwM+7N4GDCv0kMMhWhpIfCgzos+rBN0bmqujzfUe62q+a6OA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416549;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=xofBCT9BmHEfIh0oDfGZpFMbc/OiGJlOr921owt6dwk=;
	b=jTwcN7eEchEwAez6dL1f9qW/dal0uBvzyJhY64InkgxHMDiLSvna/Sv/R7XCG62zZOuI
	 rVUzxHeLsn7vfFA5A7L8Zg8mjQfrpszFTT2a3z0chDiW3EPlgBzKBFoF0C0b3+kduqftx
	 celxDDYqS0QFhimLkFLHGmFJILgQs/PivxIhmsrG/9getHTOKJn6V5gFiNfp85rempJi6
	 4E3lUSeMNh3HT2Y6ZYXP/lJvxi4V9ngtZlxlWg3L+MXq3JjwJYnd5MfjH+7ntctWT+8+s
	 7x3hrykMCfCFCBgB+VlQo1j2RoaLCZgLMo0sKQDu0CW6BCZSEUkS2Bq2TFfeG/UE/ng==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416549;
	bh=xofBCT9BmHEfIh0oDfGZpFMbc/OiGJlOr921owt6dwk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y/+9YeqDEMSy+T2FseQmpwpRzKBm0unEkgD3u0cAnQ9JSs34dMa3OnFQiouCW3CIq
	 l6TFkWYrnyV6j5vSaxk/4bgbO2+yGtMXgskuKHUcXFrfGfpphrB0E9QzCnVTyUjw8c
	 0ZWWusvWXlb3bikNF+GEUcdY49Ig3LPI0OW7qQVNzQkNXxwV+fz/9KpUcpMm8562Ji
	 IfDSkRhpiOmQBpTehuqivtuA76XksHZwoO51ElqUSC8sSYFAxkB2remPm6U/ennN8C
	 oDS9lzW4mzAwNQaOJz4u/6CrgUJZ6Nv2POSebT2yOxFIPkVOZgNIymktuftvxkgoM9
	 OHiqEJBlN4OYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1BCB3811E9;
	Wed, 16 Dec 2026 10:22:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7A9E02FB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 60E7460DE0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hQGBLPVg4bG3 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:22:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6761260E3E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::107"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::107; helo=mout-b-107.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=ytT3vdwZ
Received: from mout-b-107.mailbox.org (mout-b-107.mailbox.org
 [IPv6:2001:67c:2050:102:465::107])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6761260E3E
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:22:25 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-107.mailbox.org (Postfix) with ESMTPS id 4jq92k23Y1z3wYq;
 Wed, 16 Dec 2026 11:22:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797416542;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=xofBCT9BmHEfIh0oDfGZpFMbc/OiGJlOr921owt6dwk=;
 b=ytT3vdwZCAEn/0Z8DmEa/ORPXjgyTxbTSTHljuA/Eil9EgbbuD8C9bdbLtth+DSH4WdIDE
 wCpWpYGBiKQwhFIcdNiUFV1arz+lCsbo0Vz/HlN8R92/T6kXg+1bCOz4oncJH34nhPstJK
 y0W63D8cMZUOFujYcnV2N15DoLi3q1w8EH0HE/Y7RN+9KyNKL8Dy3+oUneP+/Iv9cLLvKS
 pcJ22BDPHJvDRx3Z/tUky8+IMJbZitQGE/dS9Zqtz0qgMEHZ4mtsIPUTSHo9BTBG58Tu/0
 SSgHtWCD8Mq9hXm0tPvvAxpH6tn3vSqq+1h4f9KZsMV19wUcdkNfabcxoYakWw==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::202 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
 intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
Subject: Re: [PATCH net v8 5/6] igb: resume the device before changing XDP or
 XSK settings
Date: Wed, 16 Dec 2026 11:21:57 +0100
Message-ID: <20261216102200.2576340-7-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-263836@kernel.org>
References: <20261210153450.1913294-1-antonio@mandelbit.com>
 <20261210153450.1913294-6-antonio@mandelbit.com>
 <sashiko-outbox-263836@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jq92k23Y1z3wYq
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Can ignoring the return value of pm_runtime_get_sync() still let
> igb_xdp_setup() and igb_xsk_pool_setup() race with a concurrent
> __igb_resume()?

Right. v9 adds rpm_lock, held by a runtime resume while it rebuilds the
rings and by igb_xdp() after resuming the device, so a resume retried
after a failed one can't run while igb_xdp() looks at the rings.
