Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12D3606A33B
	for <intel-wired-lan@archiver.kernel.org>; Sun,  6 Dec 2026 14:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=kFm6tpNo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgxwslpI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B9DAA809B3;
	Sun,  6 Dec 2026 14:43:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0-QdYF7gmtfw; Sun,  6 Dec 2026 14:43:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3D1048096A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796568199;
	b=oRhOZpxR9COV/cTluwH174zzz0NgUK2c8rrbpBwCLDsbh7lAEvjUVH5qBcMb9WPZxJQw
	 ybtNz7ZedU4aaOJLgdqVXUGK8f8SVg9/Zj3rWqYGC8+YHa6XJ+9PbM8OvmVcvkuy+PBKX
	 uTuvaQu5rse0Ej34bkGgXfKyb/4ZniKQZ/bhg4kq1N/6nb/hiP9E3DNs8HgXmxila/Bi1
	 BMeDObzI6WdVEFZ7/Esv1I4WkwUgokPvIzsdVTeOOw+dh2FXA3szlEVfyOgcQOGAnsWCK
	 npwXAM2hzO3PdtyIwbf5PLdwc3BWV+j7hOU8BMObnMOOgWnyywVya39wKRcJVCgTkIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796568199;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=nNopKMxOaNsMFrFITuppHZmfmbTYduUPcdjgBuAR0rO7qGISmJdyfnBbh10v30vtZ1rW
	 EqH0W40NdVwORkzPoaZdkSAKGyDlhf0FPegPkrYURzPHPxgKzbsZ188gV7Dbu0+mnptAp
	 eopATdeGo/5dLjI+TlqYSG1L/bRszdBmQ3VgmNz2f7w6f+H+uEiwFFDu0iVwFtG+GAQOo
	 /Cxy9YImpCm0OMLt/xOwMwKDtIMyY0U8fsND98jcv5rjsana0SlaI2pi2wV5fjxPu0gV5
	 oRlULwvi4Sa6Wzpg6DLLaGB5cSZCIf5dAudtoxcpo0qPP1AisZsfZzqadZEefNNIx4Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796568199;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kFm6tpNox7rd11Q0b9uEUfb0zX2B1HBUprLso6wlf01SZ94OeYvJ2r2LWSYUwNwvP
	 Bpu79kU5MJRCuALdbLGPXDPHtZ7NSE0bb/OWgePKfiq0qpfYdD1dzqpO+wusIe4HsA
	 JIpELm3e30VQtAdiM5P0GMH11HeNaY3lA631YuD/F817f3dAxYepvpw4VcDT0x88la
	 9XltAL2eg6LeuMxwct+RU3Ct/aKJ3KfZz+A8dh7hIXMrjfRCS+3P84bSSanT1PlXT1
	 rSxI3RptQnjXyM41o7u/Mdmq6uRezFvYrmfhr2tqjnryLMCGSgHDXgbwygUOZWEp48
	 Ia6qzz6ZNBcRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3D1048096A;
	Sun,  6 Dec 2026 14:43:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1BC3C2C7
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 14:43:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 01D5D40648
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 14:43:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id beoqMSur-0Mx for <intel-wired-lan@lists.osuosl.org>;
 Sun,  6 Dec 2026 14:43:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5512140634
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=NgxwslpI
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5512140634
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 14:43:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3C06940264;
 Sun,  6 Dec 2026 14:43:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E88B1F0092B;
 Sun,  6 Dec 2026 14:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796568196;
 bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=NgxwslpIctB3bqbhCSSBuroobyLrW0lSvbaohTLRa8rg3tzMVNSdctTxYJiQChIdY
 2QwY0k6dGpZLXB0AOLwx8e0MlVlhCtl0RQREbM+w3I+JOaDIkYDS1dBtU6c9xC7aW5
 ivb0oaUPA+w6JQ/zJ3tPfnYJwMsngvIIyKLWGTu806bW6Ui5sIVnWnTMnt1VMEJPVu
 h7v+nwVkIbC217WhaRu3NyONIHiwGHH9JkkGnI5RyPOTGLuceLqUE4v9qeFYGqKq4C
 bVip8a/d7LKDDRyt0PG8zXBKOXmfkaUKlf0QoyEwHs99HjDr20cARQbF3kFlN88ffE
 Msh296xytcD6A==
From: netdev-bot+sinfo@kernel.org
To: pavankumaryalagada@gmail.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 syzbot+e0abb1d45ac291ebebeb@syzkaller.appspotmail.com, kohei@enjuk.jp,
 aleksandr.loktionov@intel.com
Subject: Re: [PATCH iwl-next v5] e100: prevent shift-out-of-bounds in EEPROM
 access
Date: Sun, 06 Dec 2026 14:43:14 +0000
Message-ID: <179656819488.3307.399799721157617185@kernel.org>
In-Reply-To: <20261206144039.7882-1-pavankumaryalagada@gmail.com>
References: <20261206144039.7882-1-pavankumaryalagada@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
