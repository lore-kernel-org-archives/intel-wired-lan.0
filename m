Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267F4606A31F
	for <intel-wired-lan@archiver.kernel.org>; Fri,  1 Jan 2027 15:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=yLjjjRJO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uTDjbEwV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0354980BFF;
	Fri,  1 Jan 2027 15:41:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RxG2ytCM5ONU; Fri,  1 Jan 2027 15:41:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6FBE380C0B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798818091;
	b=jrul9Wxgi0mK636NHI1eF3h1KMMMfqjhwwYRbwNHcD1rehenlB5w7zuEbsGpaHFRMLmP
	 qRtKDAVgfSsjIGAN3BK8CfkeMGwp1rsNrjFTq/Q3DhpqvwB3WWvtbvYmMi9wR5bfMzvlQ
	 IJChHkrqEnkGxZEBqY5ifvE89bQx1hi5yTyZNYkMekgoszPqhY6gKcIrGoaMher2pmRmE
	 1ShE+uvBvCOUoppcUqbC0mPzVE7KapZj7eKPIAndcqlnuEWbrPlY4rOfkpYAb4Wmo0Afn
	 Pbcnm5eTxX9W7ZmURHqSHvHdvpET5FJS+4dmiA5NcT8IT4m+eBahpsj2MLckq1HSKKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798818091;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=SDJUpE5VBJdpx26bfK9ad0ChUSVcME6omHWC89KnDsI=;
	b=JlHOCTyexu4SIfdLwEo/VTxjcMi3yDrDfJ3n7OqD0DTJG4hOzJRV+OL3MPjGw7+9Xj1d
	 4yY2/399HgfQZrqb0TcFrAnP/oYe+oZ0INNVnBUhh5PyIUrODZmX2SqkZ/jRMwAtskPst
	 JsrA5Q73HCPWk929vgrL5Rez/Ab8+/zMsBuPQj18+RKOQNLRzZGAWQ68ovZy3JKS6uznp
	 F2QgeiGBOg9n8PLHysn/DA+NB8RidMeaUsKoVujBJ/jWRCR+5U1B7vpERe1fH4ixXD+J+
	 cbQEGxIXqir3wp/dHHoWMzqMQ0T4N/Iq0KVKDVKTi+nunyVJNa3MNy/hW2JDkl1w6Qw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uTDjbEwV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798818091;
	bh=SDJUpE5VBJdpx26bfK9ad0ChUSVcME6omHWC89KnDsI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yLjjjRJOg9rDjw97u5asuMM7pG9MBjAHsRG6mmsvxsauqe2HXNhTCVr8f85hhAXPh
	 kH7sfIm/r/w6cbhQAUNfP1DDae7sW5bp2SsgNDaos+CbEylVOkcrOJveC9+rxb5OPp
	 TzmUiPwd3wuS8pzMSfyYNbAwiM+qnltxvNAubaLVmjSFU9PpeNtl5Yg2HOVExG1Rdl
	 c+ZkYMoiY1TIl4teupsnch3O07a5TozjJa+vSrmvmzGlm57JwmZ2gp3TEjBg0xo8rw
	 t9X2Uyfr9aGMeiIy9N1G8O0boriwq5DhJSI/Bz51YQjBeg9f+S/+XpVQNuUPkUmOEZ
	 2KT1/qq3/i9Jg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6FBE380C0B;
	Fri,  1 Jan 2027 15:41:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id EC459D7
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 15:41:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D1B9080C1C
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 15:41:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dWqrH8hw6fMX for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 15:41:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E9C4580C0B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=omermetekaya0@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=uTDjbEwV
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E9C4580C0B
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 15:41:28 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so63311845e9.2
 for <intel-wired-lan@lists.osuosl.org>; Fri, 01 Jan 2027 07:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798818087; x=1799422887; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SDJUpE5VBJdpx26bfK9ad0ChUSVcME6omHWC89KnDsI=;
 b=uTDjbEwV/+zWPcofwxxsGY4xoWJfz6PXjzlnW8Kicoy1AgSN2xfz0pioLmj86QfcH0
 N1d6Y1jmgULO7Yy3nEu/DWCY3O3Cff4BM2hBA0TPUwc4Qx+so7SdOIKHHHGzbHxI0JIK
 JpqQrN6D5xrfPPCmNh3Ygi+Z7OlQ7cIvsCZ3PhSOPOqw2pX3jDUtS38uV+G/7loCz1CQ
 obmsN145o1uoaT4bCkoAY21QgFVgYefTTeTy61CpRS89vu44ovtzvDiNF90kUZfTXOZE
 KD7k4I7t20Pi+7BIFO2DBnbnU4JYfS9GURqOFRklVQp66zwGusZQvST8lbiwKFmAObtP
 FV+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798818087; x=1799422887;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SDJUpE5VBJdpx26bfK9ad0ChUSVcME6omHWC89KnDsI=;
 b=BUeImu92aPvWzEe81m9kr2j9fITU/BZZ8GstI/I3Y0GMlcx9mA+4RhRAIN6essx/M2
 dsy6NAE8DHIxB5OElDR2j8fKqseeQoXCcE5xrehvP+etPbj71Jfca5ASvWhuabueSreY
 Q/5P6hzSZematGVI6HdO3y/0cy0A6oroSCDVzxYBc+pp9yH72VliwiSifKV5quKz1glE
 AhjrkEt6vsrLNbSH74EeVt+71QPMv8h87TewLo1HsliAAlUOdcU1eCAdhzCtm451dmGc
 S5GjKRFrpnnLxZhRBFNwOdPz2WngmtgS+FV+WTp36DLtzn1VZ0VTE5Y78C+wlGQQ4NnY
 PCIQ==
X-Forwarded-Encrypted: i=1;
 AL+hErETXMBTktLwCe5UhgSnyMCC23KecLhOXnHVjkhmQMUU5a8uCUggM1FD0/XdOPsig1HGuRHwULOp8b++mi0G+Z4=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFr5dmhEXeunLxcMkn/KoA0zA7x/HQUT27+tRtBFlxdzQLdh5z+
 g2oeNm5aLfGvNuShiMSzZWgbJvXEx3ptuW6gIXumOKihshy9Tmd+cIJB
X-Gm-Gg: AZFdTZf69goMfl6yVPHwl1dceoo2sHWDtdBY2CoBIgg9m/kMmf5GrThlTVhj6mNWsGK
 ag56rYWwz7WIPQKgEHQCXLpdccX9d2hiuiNK7u6Di3uBE4E+7IlROtK1J2iyiti5aMgiZ/8Hoxb
 lGH5g3JllmvlhV2NuRfoBiry12QsDdAAaT0/vUXjbUwhDldqFogOBBq5sb2pVmiMEFp6vsXu2AT
 D6X+ob8EYD/1tpqx+FZHVgdFM1Bg8JuQ68pUKzS781kBlx5EfO5LQ6CEobvct3hNuKi+mMF7kVO
 oz52pkxz4mwGtiyL5UvynwkRJiXFVPwIaKnky2fiJQobzKLQs31d8OM9ouqnNty8Rj06Y/nZyYj
 IQtyE5UZQLZSHRIcLSgCczUxNFD/u1XVEB3zQR1LejlJSV/C2+8NQs4nqdEufUjsop1PirwpeB9
 tR8Lqei/tFPdANxtl0adrb+V9s5V/byOQgoi1NN38fE/CZyS3iWoYM8Gj5+IV4ovnH3frQ/v6SP
 WH6P53V9DmY4Q+F3LNvcEi5ft5v74vJBe7lhKna3jc5ceDzXs65NkqXFO+Myh76QmirD0B7xX8f
 afiiTRVi4m0ALcgOZS116ncAcXfNVWqohsbpPtc8XUT9/K0/
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id
 5b1f17b1804b1-4bdcf85be62mr457853995e9.3.1798818086790; 
 Fri, 01 Jan 2027 07:41:26 -0800 (PST)
Received: from metepc ([46.197.184.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb7f9889fsm836835535e9.1.2027.01.01.07.41.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 07:41:26 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Shannon Nelson <sln@onemain.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, Raed Salem <raeds@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>,
 Steffen Klassert <steffen.klassert@secunet.com>
Subject: [PATCH iwl-net v2 1/2] ixgbe: do not handle VF IPsec requests without
 IPsec support
Date: Fri,  1 Jan 2027 18:28:28 +0300
Message-ID: <20270101154101.574462-2-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101154101.574462-1-omermetekaya0@gmail.com>
References: <20270101154101.574462-1-omermetekaya0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

adapter->ipsec is NULL if the security engine is disabled in the device
or if its tables could not be allocated. The VF SA requests do not check
that, so a trusted VF can crash the PF by sending IXGBE_VF_IPSEC_DEL.

IXGBE_VF_IPSEC_ADD has the same problem, because the vf-ipsec private flag
can be set without IPsec support. It currently fails before it gets there,
which the next patch fixes.

Return early in both functions, like ixgbe_ipsec_vf_clear() does. The other
users of adapter->ipsec are only reached after an SA was added or with the
engine running.

Found by Sashiko. Tested in QEMU by calling the
driver functions with adapter->ipsec == NULL: the delete request causes a
NULL pointer dereference without this patch and returns an error with it.

Fixes: eda0333ac293 ("ixgbe: add VF IPsec management")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v2:
- Check at the top of the functions, like ixgbe_ipsec_vf_clear()
- Describe the other users of adapter->ipsec

 drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
index bd397b3d7d..138d35bd1a 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
@@ -882,6 +882,11 @@ int ixgbe_ipsec_vf_add_sa(struct ixgbe_adapter *adapter, u32 *msgbuf, u32 vf)
 	u32 pfsa;
 	int err;
 
+	if (!ipsec) {
+		err = -EOPNOTSUPP;
+		goto err_out;
+	}
+
 	sam = (struct sa_mbx_msg *)(&msgbuf[1]);
 	if (!adapter->vfinfo[vf].trusted ||
 	    !(adapter->flags2 & IXGBE_FLAG2_VF_IPSEC_ENABLED)) {
@@ -988,6 +993,9 @@ int ixgbe_ipsec_vf_del_sa(struct ixgbe_adapter *adapter, u32 *msgbuf, u32 vf)
 	u32 pfsa = msgbuf[1];
 	u16 sa_idx;
 
+	if (!ipsec)
+		return -EOPNOTSUPP;
+
 	if (!adapter->vfinfo[vf].trusted) {
 		e_err(drv, "vf %d attempted to delete an SA\n", vf);
 		return -EPERM;
-- 
2.43.0

