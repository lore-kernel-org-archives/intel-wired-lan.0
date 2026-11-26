Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07EFC606A325
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 16:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=qturwH36;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=NehphdrY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CFDFC80E0F;
	Mon, 30 Nov 2026 16:22:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4wL_6IthHRcr; Mon, 30 Nov 2026 16:22:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B1B7780E0E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796055721;
	b=Fb1Xarpeb/XKC2zIqRqtAnM8GXZ59ESKcRuA9eEpVCwWPdOf+3PpirZHVELpCJRbYRwG
	 sPB2n/UObW/sndBXQgqi8ayWzbMlt1Vsv0bQTCEy03LHR8ZmsaZMxAaqkrGKf/1Wl5qZc
	 jxrbLFhuS2/8KwIcFwPZqTS3vmmganZkIChgpuYW3Ui7EccjO2c4JrTg4aXH2uP6SCPOR
	 MfYAxuhLWUN8qurQ/t7Dt3g9kIvH3/3dy6ZSNVGqggWu3u09jMx52OmjmXiGO6/oXoami
	 pLXEESWzBkgmmEfNo9Kt7hkuHYgN11XIvX65weXlUut2S731hjixRfXM6vZfwcQmpew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796055721;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:
	 X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=uPDIrhBZZQhYm/jOhRKU4pdro1NOP3kPaXWAAZHnIVc=;
	b=Ge/1NXOaz0WNrlvqn+6R/kQEggMf+Hgk+3vRp/e9dJX91XjI/2/XrxvxHUZ8f/pQD5mn
	 1nJd463yNuJiAsEv+0lsW8ak7vENU7nAC828fAK3WiKWjM8hgytaTia1vafoaeBLFmfHu
	 n1DZ61OYxdV4lCLzkfPRbu/malaPhJvWDDNe8yW4Vv/9D+vFcVyQhvi4s60uSLLvDAurz
	 1S/SLXJfXwH+vsbskQmvL7sXJf68sPx6jT5R06eJcmfCAgLrjSJLUjuotxlw1iOofsV9o
	 gKDsxlg6lfS+zD10AQOSN0YaCN50078j5+IF3cWF7taATQwg8nGUqz6SvvoxjJlu0YA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796055721;
	bh=uPDIrhBZZQhYm/jOhRKU4pdro1NOP3kPaXWAAZHnIVc=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=qturwH36qHgTjM6v0mifSOnCnLem+1VxJTO8DiOgTHdnZk1fwUdLbxNC0T0ymj0l/
	 3YmaTIMwncW8/HelGXhXo/FC2lXadtAyV7yJdxGJe1+Ae1NYR6LMdeyH84pjxI3zmX
	 mrMuAkK6uytV6hl6SCy8Fw4DqAhuOcJV+bCebCgvw1h4SrnRyUjkOzDUviGnbI/Nl0
	 c/pi2OYzm6KqMXpcEMYchfkPU+s+aRK0mLkRkTgwQKYZDGBVOyVP6DBuxlDekfShlh
	 X1S8Imh7VArDYX7jSUjKZiydz0nzZgBUkdnmKfJmbn1SocBZt8T/85qHRrJH2pRYdn
	 f14O3QP674ZwA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B1B7780E0E;
	Mon, 30 Nov 2026 16:22:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C19832D
 for <intel-wired-lan@lists.osuosl.org>; Thu, 26 Nov 2026 02:21:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2174660725
 for <intel-wired-lan@lists.osuosl.org>; Thu, 26 Nov 2026 02:21:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z2Bxw_-z-dc4 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 26 Nov 2026 02:21:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BF7B960671
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=111.22.67.139
X-Greylist: delayed 318 seconds by postgrey-1.37 at util1.osuosl.org;
 Thu, 26 Nov 2026 02:21:37 UTC
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=cmss.chinamobile.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com
 header.a=rsa-sha256 header.s=default header.b=NehphdrY
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=111.22.67.139;
 helo=cmccmta6.chinamobile.com; envelope-from=guohongyu@cmss.chinamobile.com;
 receiver=<UNKNOWN> 
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com
 [111.22.67.139])
 by smtp3.osuosl.org (Postfix) with ESMTP id BF7B960671
 for <intel-wired-lan@lists.osuosl.org>; Thu, 26 Nov 2026 02:21:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cmss.chinamobile.com; s=default; l=0;
 h=from:subject:message-id:to:cc:mime-version;
 bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
 b=NehphdrYlNJuhK/r3Pgz7mDNHQt6RPkJll3TIxy+8ZS1PPYun3eXPNZIY42GfunhZS+ZdWAJmcK5c
 0sCASkkkykHR3NQBrS26wGVuMPhnDz/w0Ge5ub26/IQzJqKuQusv6bIeAsfmjYpPOfz0GxbBL00Z+y
 aR3p5ij53/BkqIdU=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
 by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b07966d0af-5bde5;
 Thu, 26 Nov 2026 10:16:13 +0800 (CST)
X-RM-TRANSID: 2ee96b07966d0af-5bde5
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from localhost.localdomain (unknown[223.112.32.189])
 by rmsmtp-syy-appsvr08-12008 (RichMail) with SMTP id 2ee86b07966c228-589e7;
 Thu, 26 Nov 2026 10:16:13 +0800 (CST)
X-RM-TRANSID: 2ee86b07966c228-589e7
From: guohongyu <guohongyu@cmss.chinamobile.com>
To: intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, alan.brady@intel.com,
 stable@vger.kernel.org, 13057616121@163.com
Subject: [PATCH] idpf: fix vport_id used as array index in MAC filter async
 handler
Date: Thu, 26 Nov 2026 10:08:54 +0800
Message-ID: <20261126020854.233971-1-guohongyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 16:22:00 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

idpf_mac_filter_async_handler() resolves the vport for an incoming
ADD/DEL_MAC_ADDR async response with idpf_vid_to_vport(), but then
ignores the resolved vport and indexes adapter->vport_config[]
directly with the raw 32-bit vport_id from the virtchnl message.
vport_config[] has num_max_vports entries and vport_id is an opaque
device-side identifier that the protocol does not bound by it, so
a vport id not smaller than num_max_vports makes the handler read
past the end of the array and use the garbage result as a
struct idpf_vport_config (spinlock taken, filter list walked,
entries list_del()'ed through out-of-bounds pointers).

Fix this by using the software index of the already-resolved vport,
adapter->vport_config[vport->idx], as every other call site in the
driver already does.  The index comes from the vport allocation
slot and is always in range.

Fixes: 41252855df77 ("idpf: add async_handler for MAC filter messages")
Cc: stable@vger.kernel.org
Signed-off-by: guohongyu <guohongyu@cmss.chinamobile.com>
---
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
index 1caf52706973..e72877242612 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -3794,7 +3794,7 @@ static void idpf_mac_filter_async_handler(void *ctx,
 	if (!vport)
 		goto invalid_payload;
 
-	vport_config = adapter->vport_config[le32_to_cpu(ma_list->vport_id)];
+	vport_config = adapter->vport_config[vport->idx];
 	ma_list_head = &vport_config->user_config.mac_filter_list;
 
 	/* We can't do much to reconcile bad filters at this point, however we
-- 
2.43.0



