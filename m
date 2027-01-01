Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98FBE606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=CmjrzoSo;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=Mnnt9jA0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7B6D780A76;
	Sat,  2 Jan 2027 14:12:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yr5dT9JeATja; Sat,  2 Jan 2027 14:12:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 56E65808C6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899121;
	b=T18N0n7vepmfphv99HvTiaMYn7qPBrE1ER6QWX8Wbgq+1Etrr2R7m1xuDTirvsr7uFbo
	 cjynYXhTk+WFyxPu3tvC5PqLqV9FG0/nOvm3mkAr6PEnVz7+x7vbXjjwIe34f8OTvQRw9
	 LgewBpteywqKZ8o0h/lXFhcfQElU/oeodMNYImZor72lwxjQdHz5MjLg76j7cVdHBt5kU
	 u5LO6/Go3C5YYz129F1Y1WUX0oRthxBGbtVta2yRjwDCwwYA1q/fVnjajMcu1eg1u0tc1
	 /WZiKMMIKFedt/HGruMfLbkJepjY5vm5z0xrU0/3Q4ej4mO6cwuogpQ8X/cEXB0wt7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899121;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=NnsFTVZ1bV44ASZnAQ2rbIso5OC3BjnKSKRoNJPH4XU=;
	b=FbDa/W3fMLcJptrPBFQB4tMnYsjrbzlyNeflTyTIy6d4Br5evoLINjVKb30mq7RrHWl4
	 s0VU/vPgiEP6RA8kPngyQqn+LsTfxma92YKb1SRfasupbyT4HlikiPm8UfBjFj40wBNPr
	 tw3GgFI/CGgNBaMkiVtFsHnE1CxAI/ikQRruMM0XsbK+GyWCTVLoSwb70icTNh6clGIxS
	 eootLF8+eNsAFQr5BRjtHQXsUJ3bAIwN/Q9+6Whg9Yi93zBE3m4fvrOxUdNIg/iVXQj2o
	 qxIwGQ1/yOG10HtiJAXWxPPPrcphjuy+S5hEJBozq6fMO/xI8Ul3bLWsVAgu4R6SFpg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899121;
	bh=NnsFTVZ1bV44ASZnAQ2rbIso5OC3BjnKSKRoNJPH4XU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=CmjrzoSo13/zMu6xC8RQKH2d+3Ca4a6tCxKmvp7F1GGl08vqAqBDwCtUkQTQ4mtXR
	 R8y/e424oPjpzScQpjmor4ONrwPVivXe8IG/BSMDVoAd64NsLO5MckftII6pwM9KRP
	 i5RbrmDiH1m2+ps2i1mLB7rxLO5TqTbjxFLFF8N+XIKzyCRToyP1ldK1tWto0yP2k7
	 9t8aDK7ZrKSxoHGcHxxGdiNAuI8VlN1xHzVvQq/nwNfZxACE2BiCAwom/IAtVvRi0C
	 FK2cqGGA8Jie05mwyA7S0MMOBb8XNM9AbnfWayw4x/gqw8qGEEDsNZ6qV2G/Q4IzYX
	 ouTaZadT11ZWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 56E65808C6;
	Sat,  2 Jan 2027 14:12:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 70A6DD7
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 12:04:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 56C61405C8
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 12:04:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rd4HvN_krJgS for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 12:04:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E31AC4051A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=185.67.36.66
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.67.36.66;
 helo=mout02.posteo.de; envelope-from=nick.hainke@posteo.de;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256
 header.s=1984.8680eb header.b=Mnnt9jA0
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E31AC4051A
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 12:04:35 +0000 (UTC)
Received: from submission (posteo.de [185.67.36.169]) 
 by mout02.posteo.de (Postfix) with ESMTPS id D083F240101
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 13:04:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
 s=1984.8680eb; t=1798805070;
 bh=NnsFTVZ1bV44ASZnAQ2rbIso5OC3BjnKSKRoNJPH4XU=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
 Content-Transfer-Encoding:From;
 b=Mnnt9jA0vnNxBg1LsCs9iOeLD7EYCM/iOx4HLmTRUPcOWm/L5EILLnHM/TG0tU0zC
 Cis0zBTb35M7fOF7zLPpeQS2++haAItWUGdQ8yJX3mTvPwYhzMyxapDLfkkLCye0Uq
 NtMdSeITyMquQwKvUtcWb3Ik9OsSeHXHAIdSKUgkGc8nZPtT+/Sglz3ciK7S+jQcXB
 tnuet1196sudiZcWb87o2/ntGdud3bJAuw15qr5TxbpXDFwCjXb0rRYDHt+RjC34hw
 1+/neEPafaajweFn/5UTMrgd3PDWGnolSDtm214DP6CIN1thNJUDM0Qih2F1+fCYUJ
 XzHEOKiJ2RKSg==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4k12Y773ljz9rxP;
 Fri,  1 Jan 2027 13:04:27 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>
Subject: [PATCH iwl-net 0/2] igb: keep the i210 clock over a reset
Date: Fri, 01 Jan 2027 12:04:29 +0000
Message-ID: <20270101120406.77840-1-nick.hainke@posteo.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 14:11:45 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Every reset of an igb adapter sets the clock of an i210/i211 back to
the system time and drops its frequency adjustment. With ptp4l on the
port that is a jump of 37 s (TAI to UTC) and a clock that runs at its
nominal rate while the PTP core reports the old adjustment.

Patch 1 keeps the time the way igc does. Patch 2 remembers the
frequency adjustment and writes it again after the reset.

Tested on an i210 (8086:157b) on a port without link, with the resets
triggered by MTU changes, by taking the interface down, and by a
runtime suspend and resume.

An AI coding assistant (Claude) helped to find the causes and to write
the patches.

Nick Hainke (2):
  igb: keep the time of the i210 clock over a reset
  igb: set the clock frequency again after a reset

 drivers/net/ethernet/intel/igb/igb.h      |  6 ++
 drivers/net/ethernet/intel/igb/igb_main.c |  4 +
 drivers/net/ethernet/intel/igb/igb_ptp.c  | 89 ++++++++++++++++++++---
 3 files changed, 87 insertions(+), 12 deletions(-)


base-commit: efbde24d4ad31c5bcf05e082a1fb1d932b1c35c3
-- 
2.98.0

