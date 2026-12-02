Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E13C7606A32A
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 08:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ZeFvyeul
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C281A606B6;
	Wed,  2 Dec 2026 08:03:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fuHvPfDwn1Re; Wed,  2 Dec 2026 08:03:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 039D4606C2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796198601;
	b=dePr9Eoq4sc9s44o3qT8oT6iSrJFo54sth+2bMr2QuzHS9qiUkWrUY+FdRQ6KgduqXEj
	 E9mmT6ykJdL3kLn7Qg9re/Cs49SO4PhsaRrQczueIHD5RbyHRWSgiD/J2MSfY9n4YoA6u
	 GrncgNNngSDqcogNJ7vh5M4Q2uWPf6j7fRDcUtd8KkD5f0NuFWO8/qwHPajTZWCS4RNKB
	 QEj5APh/0bnLwHyB2SjagOF0xXw8VBD4kojk2axNh2PrWJ+6QnxeypfY1Wyd8Hyp415qE
	 ZIojejq3cIyosuCmWtqLmj/Ijf2ddaH9fVI7ID3KfL7NWRcI43aBRhI9Hcg6Wo9NcXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796198601;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:Received:X-Received:MIME-Version:References:In-Reply-To:From:
	 Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=2RHl7843wY7DWqQhSGuz7ypAo8GgYXCWtgufopXJ1PM=;
	b=Bs/w/KUVqklObH3oUtS3xHXltMU/xsXm981sFwB92766Wf2J2XIcGecWkGhOpTKhRTag
	 1PBpRoqMKnOTGW3bzzfhHzSvyT+mKVsCfuHWfIo+5kI1eY5TNnabLFMRxWRmq16ix2Sd/
	 Qx3b1V+UInu1rHhxfFkRgrVD1Ithdtq6hN5p/qVE8kX4W2mLu/p8BtfPg1D5Q6oJLcQPM
	 ipE0EboLZTtYBENS/SGVtiXem42OSRdiXyLpd08ZRBgxQ8iuiHHBuCFUEskNxt6Rqvk7a
	 mzpRF8IMA6m4XjU1b3AJuZ0fKBw5uQi2k3qH2simGbqz/ZA7i4mHCk47z0V8dnH+kIQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796198601;
	bh=2RHl7843wY7DWqQhSGuz7ypAo8GgYXCWtgufopXJ1PM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZeFvyeulV/pengf0IR+ByuQc5zAHoEFE9kksXhNeLZ3yEBO+29qMlYta+bGWbBE/J
	 A6KooN7GrlTk2moLMUG2PFSXedGmqrQuZiG4V7nFR2JpbH68O3tb18DdHhojKDuPrs
	 WlJIVdpMA2jtgL2PRk+nLyc6q4NmgYdRcHaJgWPDZ2o+Z5BieoXOTP5pc1nNc8zf3b
	 HYCoxnVO6k7nB+rsZj2QavudVBdiyLKBCCbuMV/wem0yBWtbWN+XoLnQDl96ZquiZw
	 E2iIp8LdrjA8VyD9ci/shUJ5KZA4vw74tNyQJ3Fwa5iv5vKZGeUpXpvcFTlx4dr6EQ
	 r7FEa6WRlR1Dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 039D4606C2;
	Wed,  2 Dec 2026 08:03:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 420842BD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 08:03:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2858A40794
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 08:03:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FQJSkIC24_Hd for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 08:03:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5703A40556
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=209.85.210.181
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.210.181;
 helo=mail-pf1-f181.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com
 [209.85.210.181])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5703A40556
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 08:03:17 +0000 (UTC)
Received: by mail-pf1-f181.google.com with SMTP id
 d2e1a72fcca58-8a070755c8cso6099395b3a.0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 02 Dec 2026 00:03:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796198597; x=1796803397;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=2RHl7843wY7DWqQhSGuz7ypAo8GgYXCWtgufopXJ1PM=;
 b=r8xyzaC9lAPwpl2tmVDBi861QSjevDHcn8YJutcRxgRy52p+T7y+TpoUKFZVa/ty5j
 NWMK7VWYAChVFjvYIEtKFr40hiNGtFIDZv9ri10S0mbp1EGXZXLqBqOLeuCNAWMtHmL2
 H6tISPc6mUwZK6Q28cKxrpL0gXMcPKBtuBNf7JAYi7fMrkTPmsnZh3GdMc/TBBYeDN2S
 DcTTUoWLnsnhLnIvyWuCsaCpYbdyNiMz8M3CtSIt6671c5+zNvaksF3+3TWWTS0BO/WP
 wyM74jdiSq62IPSszYgmoQX7DqJliNh3TmIrdX4NnwxzcnlWMnXf23XKrhloI09rJAfb
 xeeQ==
X-Gm-Message-State: APuU4Z+Z8rlRlo2afRMdAw4GjBE/gbARhhNk/CYy9aNMj1a3xxkDb/4/
 vaFjFEyDMFInnB9Q1qG1MVqIuPUuC6MpI1j8glnyamjLC4J8FBU1IH9Czs9qrki6
X-Gm-Gg: AZFdTZd2ZzLGk/eUQRzDNOyS9hiC5JH0zogpYa30RuN8t35jhdi9hNrtNQ5MBx3QyIx
 85/twN4c4O3d++Ps7+vIDrCKH/3DssT5edrvAkxOKFJ5iJNXAF6M/Cdh+Sgfu7llNymkGqYQCX3
 XmAtM1nXvfRw9SC1ZxE/dWahEhBYNYurSfhra1yqGZWSPHa+qseXgILt0sOp6UzmZnFc4QkR8gt
 nrnM81hAPkn9YH5uxUcUCTKCx/jCHsILnbuRmhbNuhO0Md7zowP/9CrdZYLIeywG06jpmJOe/7+
 2oVbBf+6PMNKDmBMDjp/JFeZCw+U/SclSd/O6lYuuOyGOQvzx7Mel2XEO5bi/1gZb+5RTVcn4gE
 LqaxYJ+q4i/BQ2k8SOdz2rXQm4h+k/U6+Nw6uyS01etB4MZCVYH+aHwjrIVCSd1vLmoHLeQOSLT
 efiVUgyNXD1GTo9gRVcspVvcC9idTUeJYBa7LhyJ//KawYwEkBf4iyACmp8jhPOG0aF6y6ZqPjd
 7aK0SmOHrUlZkXi5aHki68awNktr+Cd/IYhU1iTGyqDORV85Ywx3um1Ekh+XXVae6k1XQbaPlzp
 YfxmG/RhzCXye9wK3uRjemDBKhyXyOFG5p6T83P1OP9GkgCE64mtmPE5yjnpDC/eh+yr7yL33/U
 SUG1KEHRCc/PYLxbbTUeRsgULX1MMCKeW3OQHZkM=
X-Received: by 2002:a05:6a20:c887:b0:3fa:7e90:a8f7 with SMTP id
 adf61e73a8af0-4014c74c2c6mr43046825637.53.1796198596976; 
 Wed, 02 Dec 2026 00:03:16 -0800 (PST)
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com.
 [74.125.82.46]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cea748csm20819948a12.4.2026.12.02.00.03.16
 for <intel-wired-lan@lists.osuosl.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 00:03:16 -0800 (PST)
Received: by mail-dl1-f46.google.com with SMTP id
 a92af1059eb24-1b546061d58so4999964c88.1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 02 Dec 2026 00:03:16 -0800 (PST)
X-Received: by 2002:a05:7301:4284:b0:382:1aea:c21d with SMTP id
 5a478bee46e88-3857191bcf7mr39746189eec.41.1796198595483; Wed, 02 Dec 2026
 00:03:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-2-21e6f1c816a0@telaak.dev>
 <sashiko-outbox-245054@kernel.org>
In-Reply-To: <sashiko-outbox-245054@kernel.org>
From: Joseph Telaak <joseph@telaak.dev>
Date: Wed, 2 Dec 2026 03:03:04 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ4aYotbbuKPP8h=fS89oNryx14e2fK_9DLd7vhN9SHTrA@mail.gmail.com>
X-Gm-Features: Aa3M54rEZqhtSOuUKWDPsxQXMnu2MgNydtWo5g9HTPNrtKCIpSP330WqhSCnbN4
Message-ID: <CAPY4CJ4aYotbbuKPP8h=fS89oNryx14e2fK_9DLd7vhN9SHTrA@mail.gmail.com>
Subject: Re: [PATCH iwl-next 2/4] e1000: use phylink for a CE4100 fixed link
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org, devicetree@vger.kernel.org, 
 robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 07:21:51AM +0000, sashiko-bot@kernel.org wrote:
> Can e1000_mac_link_up() race with e1000_down() and re-enable E1000_TCTL_EN
> while the adapter is being brought down?

Yes. The MAC reset later in e1000_down() takes phylink_lock and clears
TCTL again before the rings are cleaned, but frames already on the ring
can still go out during teardown. v2 will clear TCTL_EN under
phylink_lock in e1000_down(), and link-up will enable TX only while a
flag that e1000_down() clears in the same section is set. It no longer
tests __E1000_DOWN, which e1000_down() sets only after the IRQs are off.

> This problem wasn't introduced by this patch, but skipping
> cancel_work_sync(&adapter->reset_task) when __E1000_RESETTING is set
> [1] allows e1000_remove() to call free_netdev() while
> adapter->reset_task is still running or pending, causing a use-after-free in
> e1000_reset_task().

That one predates this series and is not specific to the CE4100, so I
will keep it out of this series.

Thanks,
Joseph
