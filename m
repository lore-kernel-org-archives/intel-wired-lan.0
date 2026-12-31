Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59481606A683
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=oQ45LtOT;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hnXo1l9S
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3B61C80A58;
	Sat,  2 Jan 2027 14:11:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V3ZT8dLY1KYU; Sat,  2 Jan 2027 14:11:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B3D9280956
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899111;
	b=Q2g586OfnRf8oYd0VpmwMkVnVab2ibbeFVye0/AdjLpRUWiHngPygX40wc+UeCZdo2BI
	 ycW6qT4Qrjs/PBr90CXAK5YzPEjC9oCUJqR5BwPASvJbQYQLdTP5uKD62Z4VyRDyeanVP
	 6xhHfs4KLwLd7bf5GsuhEHG7s/DSxhL7a/3Uh08SB4e2HN2/p0yHJt+FtJkN6lsWDxXYb
	 EC7JGkq3fmUzWAuWWM9KnMI6UOXlpFMsphkLR9RBQI+b7jbDuceqqiXDoKkv/nype7njR
	 oGGGQjNWRUV11umdOsB+YoiFGX1i2yC//fuDzPR54znCJIh0+UnHqYvY726oa+0MkwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899111;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=bTl+93G+2BoJ0rDjVkF0ycTAx8znS3QXI+HzyjfFtKQ=;
	b=tJwJqafvwo9iJbtl2yJDP9Tb0JbvUSoI+hNVx0jScolmfBtrRYrgBuKK47v/I+z307bX
	 wxGLypHLe/sxRR/+zDVH1sYFNtaopokelaUKZNdbzlFl7OAlWYGz4ccJNWymoaRuKL/Wy
	 pAuoN95KQUB3yyNQ+qiMWb1UtgmsiAb1jx51bgzPaeZKNorPXDgK/qcOqO/v3JenI1Evp
	 zaS9xWsoOuG3+2nBsevkJ20bTGKGH6X6WS3UxST4MKq7zYJOVIzs9naXGXXBgdenGwMbt
	 63swm3QX7wIo+ke1qHcLPBPn0DId1uY0cjZA5NepkwJ77mrXr8iw6Y9ONsyQ0W6X2rQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899111;
	bh=bTl+93G+2BoJ0rDjVkF0ycTAx8znS3QXI+HzyjfFtKQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oQ45LtOTABe2o1fi/nEHhtd7nCFafk7OtrzMS1FHHjAGpvvd5GOKHCPfRR/fVrxZR
	 NIvjMFdNEabYOf6dNeleeNMV5HmKTxPdhHuluB0sOJCPCR5dZ67s7HB8GWjXCP+Idy
	 uEvAIFOblmeRjV7SrI/IvgV3mtUoxV4Piilif+tDesTQfLKcRZnTe7AiUFuVdnXj1r
	 Ks2SG28BWdqPXSwvGdFf9Vy112+oUXeTMrO8M7u1FA5R1UlvATx7enbXcEZSMd4/9R
	 GzYIQLwKyrph1O3Nu8JRnAk0cU3dIpzJxPwXE21KDla9WNKcB05mtfVktH5zgYUh8W
	 r9bG/S6mRTYOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B3D9280956;
	Sat,  2 Jan 2027 14:11:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8476B43
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:47:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 75E9E400BE
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:47:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TQOW7uEfaZLS for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 09:47:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A06E340042
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=117.135.210.3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=117.135.210.3;
 helo=m16.mail.163.com; envelope-from=shxzhaosr@163.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=hnXo1l9S
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A06E340042
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
 MIME-Version; bh=bTl+93G+2BoJ0rDjVkF0ycTAx8znS3QXI+HzyjfFtKQ=;
 b=hnXo1l9ScxqkMlFdw1GjXReC90dBey4nrto9C4jA8nW3XarVtj0nAXtW4GP+AX
 emjQU9y6b8JC6TxPIJ55NCAJiOJ9RhQG6uqHD5r2a8u7OuSJKaLCoo/vPCudVfTt
 NQN7y8Q8xEFvJRnCpAbIHajH6WTe7Y8brKR4VBXhZtjuQ=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
 by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id
 _____wD3fyqiJDZrmxAsSQ--.35428S2; 
 Thu, 31 Dec 2026 17:47:15 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: <netdev-bot+sinfo@kernel.org>
Cc: <anthony.l.nguyen@intel.com>, <przemyslaw.kitszel@intel.com>,
 <jacob.e.keller@intel.com>, <aleksander.lobakin@intel.com>,
 <maciej.fijalkowski@intel.com>, <andrew+netdev@lunn.ch>,
 <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <intel-wired-lan@lists.osuosl.org>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH net] i40e: validate DDP profile layout and section bounds
Date: Thu, 31 Dec 2026 17:47:14 +0800
Message-ID: <179871043444.14790.4175871981735923210@163.com>
In-Reply-To: <179870941627.3287.17678814704015524673@kernel.org>
References: <179870941627.3287.17678814704015524673@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3fyqiJDZrmxAsSQ--.35428S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtw48Xw17Cr4rXw43ArW5ZFb_yoW3twbE93
 ZYgwn7AF1DZwsF93W3AF45tFW5JayDWFn2yryqq3sFk34kCF4UGanYgr9Iv3W0qrWktF4x
 JwnIvwsrGw42kjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUUKZX7UUUUU==
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7QOZ12s2JKMyegAA3y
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Thank you for the automated feedback. Here is the missing information:

- Discovery: Found by a static analysis tool scan. It was not reported by a
  user or by syzbot.

- Runtime trigger: We have not triggered the issue at runtime. Our source
  analysis indicates that a malformed DDP profile can reach out-of-bounds
  reads and writes, but we have not run a KASAN reproducer or loaded a
  malformed package on hardware.

- Hardware/testing: The change was compile-tested only on x86_64 using an
  allmodconfig-style build with GCC 15.2; i40e_common.o and i40e_ddp.o
  compiled cleanly. It has not been tested on a physical i40e NIC, with real
  DDP firmware, or with a full kernel boot/link.

These limitations were also recorded in the patch review materials. Please
let us know if further information is needed.

Thanks,
Shirong Zhao

