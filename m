Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9E6606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 15:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=8mR02AjH;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i8//Aq8a
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1E769606D7;
	Wed, 30 Dec 2026 15:29:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GsoiPDC23Ehd; Wed, 30 Dec 2026 15:29:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8C9A7606BD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798644569;
	b=isgls48ZCuI58dwhlhIkvp8r/hFVXP2sG0Al7lqDaCdYyEg8tVAkGo06NjN/9lxOdDLm
	 UvkZA7tc4Ug+yHhvLyvOC7H9i+Dp+vr8VW9TWYu5S1V/jgk/e6pwVeC3hXf/XfATe0Imu
	 U4dXH/0svu0otNv4m7xX3D4loNK/b2GbTeB73hkDfW2cr0L98zirkNTO3kgvkafIClJoR
	 D70bYmGa7eEXoyPd9R+xuCC1daM+EQsO451U36knY4D+twqRuBufCljc43gr4rxA0pGjA
	 BIQecxXBwtomJjxzTbNQNx/7kCKLiiEFrFNJiyEatlIFWjbZUqx7xeyd3Kg0VoHKCoA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798644569;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=mFm2qkGVbQp0IHAyiwM3QpfQNraQSYIE/Dg1jFeHBKQ=;
	b=si3tWT7ewHx1kAMzV5Q27hrid5X1ZNbJ5bf6z5iAhRS42yFQGs0dKaiTipbxkKbmj7JT
	 Q/8MtkOoQmd+jAyQqJ60WpOapRhWXSVXHGQfVIHsybjni8E9EDYI6Av5rQ/tO1YtqPf+A
	 5M8FyL1E4W86k63V8dQm5QrY87tUmjN4yMf0jBWaXw3mPApdHjsp5SHy/z13aK+2klcdt
	 fxTR4AtSJsE37hsxka5Xk+RgQk++0/oJjypl3jzKailJ45p3BEOLV57ILOcOUDmq77Gub
	 iE43yFILTzOLywjIBqQ0neYq6P2ndDBJXU0BlRed69NYG8AHPTZCYWx6m972EHcxI5g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798644569;
	bh=mFm2qkGVbQp0IHAyiwM3QpfQNraQSYIE/Dg1jFeHBKQ=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=8mR02AjHsdHJpHAGYAlN5T06NPkX9FYwdFluAUC6tV27BkrC7SYpqBo686FyZ/Nu3
	 CE3U9679Fr/CC+nn1+YtH/Is69qqalFdlyZGo7XzgXZtr09pqqJWt4ILKWlRbQlxP8
	 5WyPDBqJ7WBESnjMTwJlkCwCSXZcYK/sRVguV0n2z2mu3xpjEwK1TVsfXL42u8dpOW
	 8fLgjclBKIXiyg2WjxA4bmtt1ize97cDiqqjuWfMj2xcASPch6NpDQt5NdoejgsD+Q
	 ZQ9YYKdydANSlxPn7+VgFgaB6HDp+J3egXoObHO1fohPirvyseJZgLIaXAqSxNtih1
	 ECxDjrH5dxZGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8C9A7606BD;
	Wed, 30 Dec 2026 15:29:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id F3E30D7
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 08:16:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E5A3F40302
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 08:16:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zcco5u2oR7Z4 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 08:16:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 14F1E404F5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::545"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::545; helo=mail-pg1-x545.google.com;
 envelope-from=39r00awqkd6ubdjxlttlqj.htrnsyjq-bnwji-qfsqnxyx.txztxq.twl@flex--wyes.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=i8//Aq8a
Received: from mail-pg1-x545.google.com (mail-pg1-x545.google.com
 [IPv6:2607:f8b0:4864:20::545])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 14F1E404F5
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 08:16:55 +0000 (UTC)
Received: by mail-pg1-x545.google.com with SMTP id
 41be03b00d2f7-ce4b5d97351so269470a12.1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 00:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798618615; x=1799223415; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=mFm2qkGVbQp0IHAyiwM3QpfQNraQSYIE/Dg1jFeHBKQ=;
 b=i8//Aq8aVioGX8sdWEa1BJMQ+X0l6C++JaM/HK7zk9VwjvKtdTntwhy+83zqOXEbVT
 KCNusSWrTs0sa+EhJ9M4+z1hEBhOj2rpfEm0ifvjXZ6/Oin44yNOR8DYPCY3vAA4zl9J
 9rRw91rKIyNi4/gzNvWwzawl9o+rYyxEdF2NnrCJnvuXuTU/t8XnkjukT0g9jIwzOPSg
 YnLE8pCJdfWHFn3ovZ3geH3F8vpdm1LHl/c3Nj+cX8uQCkFMcMCjnkiXWiy6U7oLud9B
 lh3fffsnold/1BVcPJu9a7AMbK2NAtHR9zMT8lVkMJeUNcJDazSvSbH434I9/WUjJBZ1
 EbTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798618615; x=1799223415;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mFm2qkGVbQp0IHAyiwM3QpfQNraQSYIE/Dg1jFeHBKQ=;
 b=0k1vrB+a5+E+R/iUMbYgIpTsnXaD8iEOkZCmal8LvCvKtd89Cx1b2Y+lCfUZU7lydU
 uTMa5JDZIkZ9Ia1HwMPWARzvnlTQIQ0A3T7HjBjO41+zMghWxHE7MVWalMdzq3ufxnjN
 Y6FgvCIboIomPtXYOyFDQE39NepoRC2QynKcakn+lKYFA1l3jhJX+lObslp5m2KaxJJU
 EDXn0LfnwUwCqWUtJvkNI4AJar2mfgwvsF9xEB44vNJQ8IkrtswSnioH2ufSDg2u6iY8
 Zr6xQT18FuDxqWzO2dH2PD4fs/hqy7KFN2XWuqG9qeLuicsNlIe48sTR6B6hXTUO93lf
 /uwg==
X-Forwarded-Encrypted: i=1;
 AL+hErEbJXlz8h6yX64NenMmUq0RbEQQnL0zw87GFKEkov+PdTWnJ4DdZ6TfatWkEZZCadaz9a7gw+bB6qM++Sw+uGs=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHUnQL+CzqR2nITNvcqUOya/sypX8XeNB1nTd3tK99lgF/GXlYx
 3gYV/0CowNgF56oXL7YdGKyym78j9zApAEU+yGVBPl72hHeYwKiJwIwjSdJrP419xVET5jJd7g=
 =
X-Received: from pgc17.prod.google.com ([2002:a05:6a02:2f91:b0:ce4:3c12:b544])
 (user=wyes job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:e210:b0:425:4627:4db7
 with SMTP id adf61e73a8af0-430de2f25bfmr15748483637.36.1798618614643; Wed, 30
 Dec 2026 00:16:54 -0800 (PST)
Date: Wed, 30 Dec 2026 13:46:13 +0530
In-Reply-To: <20261230081613.661621-1-wyes@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261230081613.661621-1-wyes@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230081613.661621-3-wyes@google.com>
Subject: [PATCH net 2/2] idpf: remove the RDMA core aux device before tearing
 down vports
From: Wyes Karny <wyes@google.com>
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, 
 intel-wired-lan@lists.osuosl.org, jacob.e.keller@intel.com, 
 tatyana.e.nikolova@intel.com, jmoroni@google.com
Cc: netdev@vger.kernel.org, emil.s.tantilov@intel.com, 
 aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com, 
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
 kuba@kernel.org, pabeni@redhat.com, joshua.a.hay@intel.com, 
 madhu.chittim@intel.com, brianvv@google.com, praan@google.com, 
 Wyes Karny <wyes@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Wed, 30 Dec 2026 15:29:26 +0000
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

idpf_vc_core_deinit() destroys the vports in idpf_deinit_task()
(idpf_vport_stop() and VIRTCHNL2_OP_DESTROY_VPORT) before it removes
the RDMA core auxiliary device. The RDMA core driver's remove callback
then destroys its CQP and releases the PF's HMC function by sending
IRDMA_VCHNL_OP_PUT_HMC_FCN through VIRTCHNL2_OP_RDMA. By then the
primary vport is already disabled and destroyed, and the control plane
rejects the request ("Primary vport disabled").

The PF's HMC function therefore stays allocated in the device. kexec
does not reset the device, so in the next kernel irdma times out
creating its CQP and fails to probe on the PF with -ETIMEDOUT. The
cleanup of that failed probe releases the stale HMC function, so the
following kexec succeeds and the failure repeats on every other kexec.

Remove the RDMA core auxiliary device first. Its removal unplugs the
RDMA vport auxiliary devices (idpf_idc_vport_dev_ctrl(cdev_info,
false)), so the IB devices are still unregistered before the vports are
stopped, and PUT_HMC_FCN is sent while the primary vport still exists.

The issue was found while doing back-to-back kexecs into the same
kernel. The fix was tested on a v6.18-based kernel on an Intel IPU
(8086:1452) with RDMA enabled on the PF, using four back-to-back kexec
reboots: PUT_HMC_FCN was accepted before the PF vports were destroyed,
and irdma probed on the PF after every kexec. Without this change, the
irdma probe on the PF failed with -ETIMEDOUT on every other kexec.

Fixes: f4312e6bfa2a ("idpf: implement core RDMA auxiliary dev create, init, and destroy")
Signed-off-by: Wyes Karny <wyes@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
index 6bd2a6221a87..a771f0e856b8 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -3303,8 +3303,15 @@ void idpf_vc_core_deinit(struct idpf_adapter *adapter)
 	}
 
 	idpf_ptp_release(adapter);
-	idpf_deinit_task(adapter);
+	/* Tear down the RDMA core auxiliary device before the vports. Its
+	 * removal unplugs the RDMA vport auxiliary devices, destroys the CQP
+	 * and releases the PF's HMC function with PUT_HMC_FCN. The device
+	 * rejects PUT_HMC_FCN once the primary vport is gone, which leaves the
+	 * HMC function allocated across a kexec and makes the next CQP create
+	 * time out.
+	 */
 	idpf_idc_deinit_core_aux_device(adapter);
+	idpf_deinit_task(adapter);
 	idpf_rel_rx_pt_lkup(adapter);
 	idpf_intr_rel(adapter);
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

