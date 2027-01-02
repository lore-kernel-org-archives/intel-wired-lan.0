Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF22606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=M+0aHtrR;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H+Dsg62G
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E2EC5605DF;
	Sat,  2 Jan 2027 14:12:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y2d7YNwQpM86; Sat,  2 Jan 2027 14:12:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2D34860606
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899129;
	b=BWhibeDjluQC86nXekvyEUmnQJhXZqPXZ/W9hsIS19l89mHZ4PBhX2oHjI6nU/HPiIWQ
	 Ym4fsdmFVhU0ugKaHk0lk/VaJE1wQL/qSk6dk7ZZZhaG3uCC5QGXoNlwYzw9S3j79U1a3
	 OYy8Xvu1sse38g44cxim72MmET2/1gMau72laM22XNXM3rxSM+u3Ca8a5u4PeVuW0dybn
	 LctnOSlq0MpkpFoRf1IHTlkprk8Xvfw+HuUntilC0+eCc5x0uvwznrYHdoL7c7FIpqGLK
	 ojkgVkDI0yaoHRTBT/Hew3pYGTQoB0T3wtBDboCpI5oXBGwdNahbbs4C/y86oAY2ibg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899129;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fYPsyEK0RyBsLXjeTIPJVTtF/v9+GWVVxGNYdAmp2IQ=;
	b=m/7NwJSxcFSJPUQp84RQJySs1MZ7kOzL0yCgGCflEXiPWzUvE8YazimUHngJ8UyIxv/S
	 KCs4SAzUg+cxhEhipH/n537NDlV56VOl/bxKx+zqSzYreB8ciuZ3OxqVNRN/DS8l3I8iR
	 3u5rAGfdcAwFpwszDtCwir0QSTjBHhP04U6aZ/BxD+h7+3fzMAe3w9R00c84Vg8JQPk51
	 TCrJ12hXSOt7R2uKKSWhiRYRRoRUfvj8LFmqqlV6Vzd1MRe1trWeMwlmytaXUe4BWyGI5
	 ZodSebptnJhks7beU4yL8tp8hsltRcUsW6hnUDXjTwpwr9ImImcFV/0VeFdk3SSirXg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899129;
	bh=fYPsyEK0RyBsLXjeTIPJVTtF/v9+GWVVxGNYdAmp2IQ=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=M+0aHtrRL4fEYBS5GmVYdSWZAff50By1FZ2wgct6EpFjcgX8VKIPvkzF6ALo5CWSh
	 c/d4fjyYKfWLdGBUY+NyLq5K54Tfihs5O93Qn939kg2OYNcXEnf5iobm+rFvUOWu04
	 8kWhXEhU0lQKlZR1PB3iYA/J2ieL1D3OEU64A2pcpU5qq6A6kCGgM/2LA63G0oDNSu
	 jsqg55lZvtCyxp/eJSGbWYwJ4ZqoqMk6XY0nNftxQPTMYY05XX0L56Nhu23qn+zPIM
	 aQPtveA4J9zemcDogUYqzG8lBvBn8LkkwqwKQ1fqEHbWzfbzHnW9+zLvPLUwt7ip9I
	 JKriJAkQ/8jdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2D34860606;
	Sat,  2 Jan 2027 14:12:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 60F5A3C4
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 07:41:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 46BA0405E0
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 07:41:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jx5WjdU8aSQp for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 07:41:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1E43B403CE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=220.197.31.5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.197.31.5;
 helo=m16.mail.163.com; envelope-from=junlin_0118@163.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=H+Dsg62G
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1E43B403CE
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 07:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=fY
 PsyEK0RyBsLXjeTIPJVTtF/v9+GWVVxGNYdAmp2IQ=; b=H+Dsg62GZq7Dm63GFM
 dL2mCgxEItCQTFZJTB2IEih/rAUmgj225GLAykdxb3z4MdwT0nqE1r89O/Zbm89Z
 zcDUY6BzM4nlJksF3+StdOpZO5E9EpkjTXefWNK7nKGDGvYkxJ41i/nTlhCTRwmH
 Bu18XGuIVpNmJiwJomVtWb0YA=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzsmtp4 (Coremail) with SMTP id PygvCgC3hmwNqjhrqhiMPQ--.53029S2;
 Sat, 02 Jan 2027 15:41:01 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org
Cc: pabeni@redhat.com, richardcochran@gmail.com, jacob.e.keller@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH net] ice: order cached PHC time and jiffies updates
Date: Sat,  2 Jan 2027 15:41:00 +0800
Message-ID: <20270102074100.3216609-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PygvCgC3hmwNqjhrqhiMPQ--.53029S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXryrtr1xGF4rWFWUZw1UWrg_yoW5Ww17pF
 WqvrW2gr1vqw409w18Z3WkZF95Wr92yFyaga97Cw4fA3WUGr10vr1Dtr4ftrW8G3s3WrWS
 vw4DCr17CFZ7Zr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jGPfdUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+A6WKms4qg6YhgAA3j
X-Mailman-Approved-At: Sat, 02 Jan 2027 14:11:46 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ice_ptp_update_cached_phctime() writes pf->ptp.cached_phc_time and
pf->ptp.cached_phc_jiffies using plain WRITE_ONCE() calls, while
ice_ptp_extend_40b_ts() reads pf->ptp.cached_phc_jiffies directly
(without even READ_ONCE()) before reading pf->ptp.cached_phc_time.

Without release/acquire ordering, the compiler or a weakly ordered
CPU can let ice_ptp_extend_40b_ts() observe an updated
cached_phc_jiffies alongside a stale or zero cached_phc_time.
Because ice_ptp_reset_cached_phctime() already marks outstanding Tx
timestamps stale via ice_ptp_mark_tx_tracker_stale(), this ordering
issue mainly affects fresh timestamps right after init or >2s update
gaps on weakly ordered CPUs.  The freshness check then fails to discard
the timestamp, and ice_ptp_extend_32b_ts() extends the 32-bit hardware
timestamp against the wrong upper bits, delivering a corrupted PTP Tx
timestamp to userspace.

Publish cached_phc_jiffies with smp_store_release() and read it
with smp_load_acquire() in ice_ptp_extend_40b_ts().

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: cd25507a31e1 ("ice: track and warn when PHC update is late")
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/net/ethernet/intel/ice/ice_ptp.c |   10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index 8908b4f3db35..f4bcf1209f96 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -345,8 +345,11 @@ static u64 ice_ptp_extend_40b_ts(struct ice_pf *pf, u64 in_tstamp)
 	const u64 mask = GENMASK_ULL(31, 0);
 	unsigned long discard_time;
 
-	/* Discard the hardware timestamp if the cached PHC time is too old */
-	discard_time = pf->ptp.cached_phc_jiffies + msecs_to_jiffies(2000);
+	/* Discard the hardware timestamp if the cached PHC time is too old;
+	 * pairs with smp_store_release() in ice_ptp_update_cached_phctime().
+	 */
+	discard_time = smp_load_acquire(&pf->ptp.cached_phc_jiffies) +
+		       msecs_to_jiffies(2000);
 	if (time_is_before_jiffies(discard_time)) {
 		pf->ptp.tx_hwtstamp_discarded++;
 		return 0;
@@ -972,7 +975,8 @@ static int ice_ptp_update_cached_phctime(struct ice_pf *pf)
 
 	/* Update the cached PHC time stored in the PF structure */
 	WRITE_ONCE(pf->ptp.cached_phc_time, systime);
-	WRITE_ONCE(pf->ptp.cached_phc_jiffies, jiffies);
+	/* Pairs with smp_load_acquire() in ice_ptp_extend_40b_ts(). */
+	smp_store_release(&pf->ptp.cached_phc_jiffies, jiffies);
 
 	if (test_and_set_bit(ICE_CFG_BUSY, pf->state))
 		return -EAGAIN;
--
2.43.0

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3

