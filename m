Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF0A606A683
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 09:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=D76TpNlX;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=iLbuoz4S
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 910A4406A8;
	Sat,  2 Jan 2027 09:40:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 037htuVwoGgP; Sat,  2 Jan 2027 09:40:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org ACAFE406B8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798882844;
	b=k+ETqtUsISceyJCkpTOfpKsbrmrcMTzQ+Vjxt4eTG5Wnwlst+Mawx+bdHEEN9E5Nk4tm
	 lqjiUnWTmyP+nSe5gmFgDtYkWy4cC1z/nATBMmcmaAkleRakkGRVeZuGh4CBOOkb85tOq
	 y3atIJoFbgg88pg/gsLdfnyxnLc1EbSPN2sfwuc2ypJ0DBNM8chR69Jl2zUrMPMHc8/nF
	 ley4AaTYmPGYX2/zI/21ZGXdwtGhfryBP6SyCUPXP3tviGXAYXi42pXSsRl11IRr6+Hb+
	 K5xOAGIT5WQcHiy2f28XkwRQvgdHlPKniDGS5hxLbPmxpWiOMHJde50v/hmcp7rWwOg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798882844;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=L/SYkBpaF10KH3vGB09T6jy34ZB7oqziI5jOBv2DnWM=;
	b=dR0Usd2HqhqoguyMOpYTn/r1X1hCLenw3p2+nmo1fsyqBs5USg6IIV/iIqnsjfCAKdtW
	 Id1JbJ4GP2GI8zG/KaNZPQAI65W6hQX/8lgfJt9X+QxXByP8cLGyFU8wZBJ6RYawWHhtw
	 +tT3DBjAs9yY1uK0Ux4T/O/0X10cGk0YpoYDeWC7R9YlrYuD4bNjQmoOT/Se5eGO5gNeH
	 W6QW8jY9uJzUN1F+FEwZ9c9et4p12uUXnkM2xhU02yDh9KoQGa2PnFObWKa3c8KdL7g8+
	 thBSVmVCcPyslnW/ty3NM3C65g7rHS1jOvLIQMBkcDj3m9D6TpQTWjicQ/qySadpUqA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=iLbuoz4S;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798882844;
	bh=L/SYkBpaF10KH3vGB09T6jy34ZB7oqziI5jOBv2DnWM=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=D76TpNlXgY4QxRxmst0d4bHccTihJoFPEZGlaZN3LmpbvZchXFFSbwHvwDKBI2XJy
	 ftuWDwXPUxmm09vU+xBqFYPbpQICQVQq02cFbTdCzMql+VxE7Bz0pwx4A0pgBGT/xo
	 WpWcb1jDb6ZdGqHPSp6Rkx0GqNzRTzFS3xBNIcDHMbvkrDYAIygZ9noyKHBi/seFtr
	 36hkPw4BcU4wtoNAI8GNlAMhVcF31GI5vCySzwbd0XbpxUVyfxGFuoEbIBM+d1erU/
	 ryiXG4vGtF9yM9Fs20zknOC+dIQcE10MU3Y99+MYqEHBf350nTTjyvEqq1zFtw02dK
	 Qqc4TgxCsFuFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ACAFE406B8;
	Sat,  2 Jan 2027 09:40:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8AFB4D7
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 09:40:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7068D406B8
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 09:40:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S3l9JMMBnYzP for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 09:40:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B6E2B406A8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=185.67.36.66
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.67.36.66;
 helo=mout02.posteo.de; envelope-from=nick.hainke@posteo.de;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256
 header.s=1984.8680eb header.b=iLbuoz4S
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B6E2B406A8
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 09:40:41 +0000 (UTC)
Received: from submission (posteo.de [185.67.36.169]) 
 by mout02.posteo.de (Postfix) with ESMTPS id 0776E240101
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 10:40:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
 s=1984.8680eb; t=1798882838;
 bh=L/SYkBpaF10KH3vGB09T6jy34ZB7oqziI5jOBv2DnWM=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
 Content-Transfer-Encoding:From;
 b=iLbuoz4SA+dRtqjkAyvdS1Qhxl7zvlxHwWRMV87tWmb1NdCNbnTecOy6rEW7rcDGU
 QtM/kCMDlpV/Lpvkwsf+blMOgYxLb+hyBuqOTNkdvTHPWxrA94CFcGGV8fv22ja5pd
 sak3uHD5Cgqp1t1clx5kw5knTgzGnbrk5ju59lF4lMzeWxqL10kiUyFASTsNpI9HBM
 CWgQaNvtE9wXRsUKnfPjfPCX7+5zC1CRCtEZ+BTJdwRjVXxRZl3F4XNzSuf92f+uIn
 HOCfTKKvC2VU+MTediLnXnXAej2/zFMvxt8Xtcgiur/fcUHCUpcbO4UgM9cZ+g9tCm
 A3pWxY9gqMPMQ==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4k1bJf6mq1z9rxF;
 Sat,  2 Jan 2027 10:40:34 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>
Subject: [PATCH iwl-net RESEND 0/2] igb: keep the i210 clock over a reset
Date: Sat, 02 Jan 2027 09:40:35 +0000
Message-ID: <20270102094021.2674884-1-nick.hainke@posteo.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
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

Resend, unchanged: the posting of 1 January reached netdev but not
intel-wired-lan.

I saw Milena Olech's "igb: keep the PHC time across a device reset" [1]
only after I had sent this. It fixes the bug of patch 1 for all MACs;
the frequency of patch 2 is not part of it. I can drop patch 1 and put
patch 2 on top of that one, whichever you prefer.

[1] https://lore.kernel.org/intel-wired-lan/20261211121606.324921-1-milena.olech@intel.com/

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

