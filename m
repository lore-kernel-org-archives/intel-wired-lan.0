Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7897D606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 24 Dec 2026 13:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=jtCYb0V2;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MrVI2KvC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 57D3740B44;
	Thu, 24 Dec 2026 13:57:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5ezdjcObfyjw; Thu, 24 Dec 2026 13:57:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 456FF40B31
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798120635;
	b=flI0cHeifotoqIRvy68EoTAmsaqAPwWRgZd3EeRJ61r3Ca7lvC+C5qIn0rihKGPuKpET
	 AQN7FdjCpDJPGdmrE4F/yPoSL/UlLHuEXNO8UY7tyWeVpdiqJ8v1zvH5cPaA2lYxF7GpR
	 f5ZpdOAu4nC7rMBtWVQpMrPnlRIDsUcaKBbCG33RxruM71QN4RYc/64daVys3JkjSk75I
	 hiNW6VXePojBvape1aVFMFBdNk49Oqa9JofPmDHpBN58CfAKoVgj4oLXR+LL4N6/xwhfA
	 7RjXIQuAijn4D411c4hbaXOXPVKaEGrDygEO1nYD2NhdOF7NPfm864VQ9kOuE6N6i0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798120635;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qHAEJdyW9SLkD8nOR26M6AxNisZY4hnDll8NU1OwShM=;
	b=fKLdka55xsV4ONRNmb24/f8V0TjWa4bgYcj8Jz8TroeYAsx96Sy83Dxx4QqLnTirmAw+
	 pF74qLFmtepkNAwmHyx5dNnSJh1N6e87g5VJ/hGVy8Ps/7Z9aL7nH2cNJQS+fCoMyX/ZT
	 +U/jTAj43uryCttm8plgkAljAxZVr6UjpQUTu4Oma21GruacmjyZuSn5FcrZkN81DCuUq
	 1+2NPib789ubdL0bLixmgVuFSVzpa9eGVx8W5f6+Pb0MdqJTQ8gBv7HnTtl91Fj0Ii7vY
	 1YqMpD5DokejsnLgWO5x5QVHiHxejhNzpxz2iiEp1ZLhYIEjpz5e/qDBe5gCS/o8I8g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798120635;
	bh=qHAEJdyW9SLkD8nOR26M6AxNisZY4hnDll8NU1OwShM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jtCYb0V2Gw+I/CqD3aouShrXEPZNHxpYkjLv/nJN45n4QVyUx41k+C0P2QhaW7e78
	 6WhwVV0OBMjFdR+vQZCeMe5A0OMFapMvH7y4CmkciCJ0p+5VVtkqUvkTk1iif69gAn
	 fhzqxkaQPuUEP4Fs27ieFXcPXXx53ofZoOmN28ieZH9ZaWRU1VwO4ollm9a1+bYxhA
	 1hO6mzO294sYhZsSZVUIu8AdXet7yuHQOrZA1GHtHWglFM/Le07teekVZYTvB9as4v
	 6SdqUWP+4obvhJbjoR01+Ri3EibrOpf2VN/uu+emnuFI2JZB4Fe7j2siXzbMHdKT46
	 VwuO/4IgngNWw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 456FF40B31;
	Thu, 24 Dec 2026 13:57:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 18A9E330
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 09:08:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F2142400B3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 09:08:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8uav4-_0dz0O for <intel-wired-lan@lists.osuosl.org>;
 Thu, 24 Dec 2026 09:08:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B49C64008F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=220.197.31.3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.197.31.3;
 helo=m16.mail.163.com; envelope-from=junlin_0118@163.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=MrVI2KvC
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B49C64008F
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 09:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
 Content-Type; bh=qHAEJdyW9SLkD8nOR26M6AxNisZY4hnDll8NU1OwShM=;
 b=MrVI2KvCLrK0P9VHmob5JnQWYCDDNgSY8f4RhgjuFwVgUhn7gXkavfBw1iMdL5
 WjPYSs24gBmwl7k7w1XglTsk2CpH95U3vcICXf59ATLo4YrAeyLX1WN9EnAYrY/X
 1kpn9FhV3m3fNsQdwnuiD90IguKpugm3pDnLx1skQc930=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id
 _____wD3P3d_4CxrEdhZRQ--.52922S2; 
 Thu, 24 Dec 2026 17:06:08 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: netdev-bot+sashiko@kernel.org
Cc: aleksander.lobakin@intel.com, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] libie: clear FW log state and guard data path on init
 failure
Date: Thu, 24 Dec 2026 17:06:07 +0800
Message-ID: <20261224090607.230612-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179799696702.179043.9579507087947767031@kernel.org>
References: <20261220093448.183432-1-junlin_0118@163.com>
 <179799696702.179043.9579507087947767031@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3P3d_4CxrEdhZRQ--.52922S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
 VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUa2Q6UUUUU
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+AA+0Wss4IDxIQAA3g
X-Mailman-Approved-At: Thu, 24 Dec 2026 13:57:12 +0000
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 03:36:07 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [High] The fix is incomplete.
> - [Low] The patch now sets fwlog->supported = false on the two
>   allocation-failure paths of libie_fwlog_init(): the rings…

Thanks for the review. Both issues are valid: I have sent v2 as a new
thread to also clear fwlog->ring.{rings,size,head,tail} and
fwlog->supported in libie_fwlog_deinit() and keep fwlog->supported true
on the post-libie_aq_fwlog_get() allocation-failure paths.

pw-bot: cr

