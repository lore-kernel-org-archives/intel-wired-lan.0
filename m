Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152D1606A327
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 08:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ZdBgkcE7;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=V38xDq+h
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E284080DFF;
	Mon, 14 Dec 2026 08:34:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZBBjWLoYwH-J; Mon, 14 Dec 2026 08:34:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B212580DF7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797237291;
	b=DfVA7psD7Fs38GR9rzlsHx57lB59CVVlji84mCTgYz8T4TcdjhwnKs7GcxH2JTANVFN2
	 0bX0Us/VHo9PBDgbjprcRyZouMuJXZzCMr4FW1mQ79t1SqPZ7ZUzRkpB/XdUhfXryA0qH
	 jhGLJDl+Pqqw544ag+iK1j4CUH1GOMk5iGQlKdFGKo8oELuPkPUunD+RihpEP2Lg4mTVw
	 9DuA8KRQg62XjmYy/vs9pbPSFFLQyrZKBmP/cP52MVdSGWcipDrX3y1XKb7rV33iiapzW
	 83ndPNi0t+JnoF4qxtPIv4Ce0Nk4c/yg21ud62oSm8N7YrzV0V9OelfsVl+hlZ7WUzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797237291;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=o51yB0vZg18ee2HT1GJngFB87COHdT2ObyxKp5pOIQk=;
	b=Ku1HAsWTQuU/KmiKR3pn1oWwfsG1LfB1sqo6M04d3cuaO8zaAi66QlZ3I+JIde40Sjov
	 TVgHau1S0KyCV84MnAJyQ5nfzTt4qYOd4zyIULcrfaZltVxpG5bgHtxw4V4OL/WSr/wr1
	 Z13SkoOYuR5Ql1r3Cwa4Vs4LneFFz1UYCKJZe+iI4Mk89sX0LcqYvHPdQIbxFYfLtcdBy
	 Arn8q2VdqSsyAKyVIGJ0LdR9GShJat0WjxCs0W9Jynt0tT+UtYBjaS43XOOdFw9CkbQXh
	 RBu6xrfRQiJ4aUYR0nAbxpdtAJk/jCB+LJFqB5M0vfxKcl2+PJ/9kLywE5fIK+IpIJA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797237291;
	bh=o51yB0vZg18ee2HT1GJngFB87COHdT2ObyxKp5pOIQk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ZdBgkcE79NCYV6UbqXlSXhquJlxduU8OrYBpfEJYAuLPbEjuXTIxozd+YvW+ZzgEI
	 owR+dWLJ9KPcGi0LyyihhRjer0BL854e4+oE5EcRpdroszdIqOCCiwDiutg6P7fctj
	 J5PLHB+08UvUy1gXRbXuyp+6birKkJdkDOsFquvQsxyrIxbUEZcm0RIvF1P9SuJUdX
	 2kFD3TqX89fGbf4kDc5uWUXwx66Lrs0s2NZMgypUz/HcNwHHNXMTwvKk1JHewuIwh3
	 Vj3v/u1xtb1IFm51+oi/Qb4Gydyfvx3qpVJlmn3jm829Z2DwZvy6hXyskiPFndKAve
	 g/7ebtyHRvONw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B212580DF7;
	Mon, 14 Dec 2026 08:34:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D8EAD3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 08:34:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 267B940121
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 08:34:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M5TX5rla0MKK for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 08:34:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EA22A40108
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=101.71.155.101
X-Greylist: delayed 304 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 14 Dec 2026 08:34:47 UTC
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=stu.pku.edu.cn
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn
 header.a=rsa-sha256 header.s=default header.b=V38xDq+h
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=101.71.155.101;
 helo=mail-m155101.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn;
 receiver=<UNKNOWN> 
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com
 [101.71.155.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EA22A40108
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 08:34:45 +0000 (UTC)
Received: from AAStation.lan (unknown [58.206.232.49])
 by smtp.qiye.163.com (Hmail) with ESMTP id 70d389484;
 Mon, 14 Dec 2026 16:29:39 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Cc: Richard Cochran <richardcochran@gmail.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH net] ixgbe: ptp: init timecounter before registering the clock
Date: Mon, 14 Dec 2026 16:29:39 +0800
Message-ID: <20261214082939.2497544-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa273abf7ae03a1kunmadddab6b1902ed
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTE5IVkofH0JCQ0hMHhhNH1YeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
 ++
DKIM-Signature: a=rsa-sha256;
 b=V38xDq+hsZTsiwrxDCzOZrR6LolQP0pxYUOATm6I1cqvvnKjfx+N1RFGx+DHBB75oCqmZUhtBVXhO/7w722+YYwaVF4Axw17nTps2fctdmCuwI0zED3+Zab3VcEiR5qlPBXHRhoJLPFiaAHXqoFGtwRLgpEeuYdqk1sQSv0g4jI=;
 s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1; 
 bh=o51yB0vZg18ee2HT1GJngFB87COHdT2ObyxKp5pOIQk=;
 h=date:mime-version:subject:message-id:from;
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ixgbe_ptp_init() registers the PTP clock, and thus exposes /dev/ptpN,
before ixgbe_ptp_reset() initializes adapter->hw_cc and adapter->hw_tc.
A process with access to the clock device that reads it in that window
reaches timecounter_cyc2time() with tc->cc == NULL, and clock_settime()
calls through the zero cc->read pointer.  Initialize the timecounter and
ptp_tx_work before ptp_clock_register().

Found by static analysis; compile-tested only (no runtime test on
hardware).

Fixes: 1a71ab24914b ("ixgbe: (PTP) refactor init, cyclecounter and reset")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Compile-tested on v7.3 (c03c1a14507d) at the object level with the
default and W=1 configurations: no new warnings.  The patch applies
cleanly to v7.4-rc6 (292ac9b693fa).  Not runtime-tested: the PTP clock
is only registered on 82599/X540/X550 hardware, which is not available
here.

 drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c
index 6885d2343c48..43f2ced4031d 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c
@@ -1375,8 +1375,10 @@ static long ixgbe_ptp_create_clock(struct ixgbe_adapter *adapter)
 	long err;
 
 	/* do nothing if we already have a clock device */
-	if (!IS_ERR_OR_NULL(adapter->ptp_clock))
+	if (!IS_ERR_OR_NULL(adapter->ptp_clock)) {
+		ixgbe_ptp_reset(adapter);
 		return 0;
+	}
 
 	switch (adapter->hw.mac.type) {
 	case ixgbe_mac_X540:
@@ -1436,6 +1438,8 @@ static long ixgbe_ptp_create_clock(struct ixgbe_adapter *adapter)
 		return -EOPNOTSUPP;
 	}
 
+	ixgbe_ptp_reset(adapter);
+
 	adapter->ptp_clock = ptp_clock_register(&adapter->ptp_caps,
 						&adapter->pdev->dev);
 	if (IS_ERR(adapter->ptp_clock)) {
@@ -1472,16 +1476,12 @@ void ixgbe_ptp_init(struct ixgbe_adapter *adapter)
 	 */
 	spin_lock_init(&adapter->tmreg_lock);
 
+	INIT_WORK(&adapter->ptp_tx_work, ixgbe_ptp_tx_hwtstamp_work);
+
 	/* obtain a PTP device, or re-use an existing device */
 	if (ixgbe_ptp_create_clock(adapter))
 		return;
 
-	/* we have a clock so we can initialize work now */
-	INIT_WORK(&adapter->ptp_tx_work, ixgbe_ptp_tx_hwtstamp_work);
-
-	/* reset the PTP related hardware bits */
-	ixgbe_ptp_reset(adapter);
-
 	/* enter the IXGBE_PTP_RUNNING state */
 	set_bit(__IXGBE_PTP_RUNNING, &adapter->state);
 
-- 
2.43.0

