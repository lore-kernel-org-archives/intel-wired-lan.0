Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA39606A684
	for <intel-wired-lan@archiver.kernel.org>; Tue, 29 Dec 2026 11:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=mULpP8hZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxnM023t
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 501C1605FD;
	Tue, 29 Dec 2026 11:31:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ER04hAKrzrMc; Tue, 29 Dec 2026 11:31:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E80C8606C2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798543903;
	b=EVAhSOUSLJAUvRylzYSKnGDwDtFRhevA33upg4w2dte/oj5QSAOXIajXx4yV+x9b6WC5
	 UIfzOnyI7Byaodt5nNiYbXys2zjDXg40RkzXAp3KEotITjiLUYIjJcrYX8Pwg/nOTkqB+
	 sdBnrRtC8ZM90EpeW2eUxNlu74j8pT9r3JNgtqswVbY3cqohriI1F5LkPq8tR8sYi8XqI
	 iUhh9OKrQclGNQ3IIlLz0VNlWKK0I4t95tXuYV0ujAEKOAAVn/Tuk4xIqqESWC8eBmh4I
	 dUl9dbXCCYlxg2YNW7w+tt0C55U6/AzjPbW9UWSBCxH8F6njSfMHekJCuHU7R9EAZyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798543903;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=FXB2+j+66sDhVgTcWaC801uR/kV2I5AopEs1Kh4/dAw=;
	b=dHH10wLM/rWkq0lM4mZhfC79OElUXvGNwHoOLEq8jLIQ+JjBAibtc93CwcNydPeXyy4A
	 oA5FbMCM8CnUMMN8FioM/7piqwhC8B7kG2G7WjjQ78vhaNnTTyIli/sVknw7f+m8MlWoA
	 dIQKJkmAcwq+Jw8Xh8tgwCEsJ6lVLXsULwPJvjebsvX3QkORkxDSZDiiwBNRE7DW4k83y
	 eWCSpXDkwlqFaQ+T3G5qzLv7f5xlUjZbiURLrRB9aHbjwqxmbREZq6Rpgubev3pNVfecA
	 g0UqECuQL260JZjG2lF5nNHwNrGgMOqAXFjnWNp+Uw3MZ5lCtkRKENHmAYv+smaHf8Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxnM023t;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798543903;
	bh=FXB2+j+66sDhVgTcWaC801uR/kV2I5AopEs1Kh4/dAw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mULpP8hZLdTaqtFYNz6Xi++GaHvsOKcxlpO839kvpmDd2TyNhICgU82ASBoXKw4vo
	 BJEnCg1tcUWpW/EKr6YHvPFv+BRt++ARPTzL//aKCGcGzPOMjhdBPQqhZV9c6dgIsf
	 6WsGN0kZXEQBVA300yOnY3FCqqQ5ApwzXMC5e34T+6lgGGaO+5+OrqcCBagwzYnO3z
	 2mBtd191LAUjssGLA1MkZGLMf4oEv07cL53kPmsvBtO28MyQVXB3g1/aRovAaxE84D
	 j+HwxrddcVHor+C0Ji/GRGE0A3o/8sSs+GAaL25VGn4IwzSxuyBmq7e6HdSm7Ftcnn
	 5c+DgfSvEL8Xw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E80C8606C2;
	Tue, 29 Dec 2026 11:31:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 490CCD3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 11:31:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3A887606C2
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 11:31:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uDwEtHgL8Hjn for <intel-wired-lan@lists.osuosl.org>;
 Tue, 29 Dec 2026 11:31:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8456E605FD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ZxnM023t
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8456E605FD
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 11:31:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 16FF8609D2;
 Tue, 29 Dec 2026 11:31:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E87A1F000D9;
 Tue, 29 Dec 2026 11:31:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798543896;
 bh=FXB2+j+66sDhVgTcWaC801uR/kV2I5AopEs1Kh4/dAw=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=ZxnM023tpE6BHcDY1mAUbqsJ1FX9o+C5UE71Dfsd2KYKdebfar2dHfeMJiii4nxAn
 nk4hEDt94WHwP0DOxFPbEyqYkbrengruB9hJM74qo0de/Uvxk8qABQoGiTTw8v9zW8
 /UEnUmKPWhqRL5AVjyiimg6MPbLvRJWmUh7J1rCnCyEAjKT5UYEOv1oGOskb9emCCF
 Z+Eg/JB0wpl+BInSSK+LmjN7ky5kCBw0LiQcfrrSU4Qs6qwcWL5t8AzQTsJUEFZ04q
 FH9yNOlNkClje9GbA7erjllucLfiscQ9Wes5GfBppMADxOYhfcwXvAfrUF4V7Ms6fr
 WdWsv41qDJWDA==
Subject: Re: [PATCH net] i40e: map RDMA vector zero to its head register
From: netdev-bot+sashiko@kernel.org
To: shawnq1@163.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Date: Tue, 29 Dec 2026 11:31:35 +0000
Message-ID: <179854389557.2435140.12750843374456587669@kernel.org>
In-Reply-To: <20261225110719.158631-1-shawnq1@163.com>
References: <20261225110719.158631-1-shawnq1@163.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 (6) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: an RDMA-enabled VF can still overwrite
  another VF's queue-list head through the same message, using ceq_idx…
- [Low] The commit message describes a live cross-VF isolation bug, but
  no in-tree configuration of this kernel can reach the modified code,…
- [Low] The commit has no Signed-off-by line.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the virtchnl
  message handlers, including the RDMA qvlist configure and release…
- [Medium] This problem wasn't introduced by this patch, but
  i40e_release_rdma_qvlist() unlinks CEQs in the order they were pushed…
- [Medium] This problem wasn't introduced by this patch, but a second
  VIRTCHNL_OP_CONFIG_RDMA_IRQ_MAP without an intervening RELEASE…
- [Medium] This problem wasn't introduced by this patch, but
  i40e_config_rdma_qvlist() validates and programs entries one at a time…
- [Medium] This problem wasn't introduced by this patch, but
  vf->qvlist_info is leaked when VFs are torn down.
- [Medium] This problem wasn't introduced by this patch, but the RDMA map
  handlers race with VF resets started from host ndo callbacks.
- [Medium] This problem wasn't introduced by this patch, but the CEQ and
  AEQ interrupt causes enabled by i40e_config_rdma_qvlist() are never…

--

i40e: map RDMA vector zero to its head register

This commit adds i40e_vc_vpint_lnklist_reg(), which selects VPINT_LNKLST0
for vector 0 and VPINT_LNKLSTN for nonzero vectors. The RDMA qvlist configure
and release paths now use it, so v_idx=0 no longer underflows into a register
belonging to another VF.

> A VF with RDMA client support can send VIRTCHNL_OP_CONFIG_RDMA_IRQ_MAP
> with a valid CEQ and v_idx=0. The vector check accepts zero, but the RDMA
> path computes the VPINT_LNKLSTN index with vector_id - 1. For VF 1 with four
> MSI-X vectors, unsigned underflow maps vector 0 to register 0x25008, the last
> LNKLSTN entry belonging to VF 0. A VF can therefore alter another VF's
> queue-list head while configuring or releasing an RDMA interrupt map.

[Severity: Low]
Can any in-tree configuration of the current kernel reach this path?

i40e_vc_rdma_qvmap_msg() in i40e_virtchnl_pf.c rejects both configure and
release unless I40E_VF_STATE_RDMAENA is set:

	if (!test_bit(I40E_VF_STATE_ACTIVE, &vf->vf_states) ||
	    !test_bit(I40E_VF_STATE_RDMAENA, &vf->vf_states)) {
		aq_ret = -EINVAL;
		goto error_param;
	}

That bit is only set in i40e_vc_get_vf_resources_msg() when
i40e_vf_client_capable() returns true, which needs the registered client to
provide a vf_capable() callback.

The only in-tree i40e client, in drivers/infiniband/hw/irdma/i40iw_if.c, does
not provide one:

	static const struct i40e_client_ops i40e_ops = {
		.open = i40iw_open,
		.close = i40iw_close,
		.l2_param_change = i40iw_l2param_change
	};

The path was reachable in older kernels. The i40iw driver in v5.13 registered
.vf_capable = i40iw_vf_capable, and no vf_capable callback exists under
drivers/infiniband/hw/ in v5.14.

Could the commit message say that the bug was reachable with the old i40iw
client, and is latent or needs an out-of-tree client on current kernels?

> Fixes: e3219ce6a775 ("i40e: Add support for client interface for IWARP driver")

[Severity: Low]
There is no Signed-off-by line in this commit message; Fixes: is the only
trailer. Documentation/process/submitting-patches.rst requires a sign-off from
the patch author. Could the patch be resent with one?

> diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
> index 74b6c0ed8480e..3072d7828036d 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
> @@ -296,6 +296,17 @@ static inline bool i40e_vc_isvalid_vector_id(struct i40e_vf *vf, u32 vector_id)
>  	return vector_id < pf->hw.func_caps.num_msix_vectors_vf;
>  }
>  
> +static u32 i40e_vc_vpint_lnklist_reg(struct i40e_vf *vf, u32 vector_id)
> +{
> +	struct i40e_pf *pf = vf->pf;
> +	u32 msix_vf = pf->hw.func_caps.num_msix_vectors_vf;
> +
> +	if (!vector_id)
> +		return I40E_VPINT_LNKLST0(vf->vf_id);
> +
> +	return I40E_VPINT_LNKLSTN((msix_vf - 1) * vf->vf_id + vector_id - 1);
> +}

[Severity: High]
This is a pre-existing issue, not introduced by this patch, but can vf already
be freed when it is dereferenced here?

i40e_vc_process_vf_msg() takes a raw pointer into pf->vf[] with no lock or
reference, and i40e_free_vfs() frees that array without flushing or cancelling
the service task:

CPU0 (service task)
i40e_vc_process_vf_msg()
    if (local_vf_id < 0 || local_vf_id >= pf->num_alloc_vfs)
        return -EINVAL;
    vf = &(pf->vf[local_vf_id]);
    i40e_vc_rdma_qvmap_msg()
        i40e_config_rdma_qvlist()
            vf->qvlist_info = kzalloc(size, GFP_KERNEL);  <- may sleep

CPU1 (sysfs SR-IOV disable)
i40e_pci_sriov_configure()
    i40e_free_vfs()
        pf->num_alloc_vfs = 0;
        kfree(pf->vf);
        pf->vf = NULL;

When CPU0 resumes, it uses vf->qvlist_info, and this helper reads vf->pf and
vf->vf_id to compute an MMIO offset.

i40e_free_vfs() and i40e_pci_sriov_configure() take __I40E_VFS_RELEASING,
__I40E_VF_DISABLE and __I40E_VIRTCHNL_OP_PENDING, but the message path tests
none of them.

i40e_remove() in i40e_main.c also calls i40e_free_vfs() before
cancel_work_sync(&pf->service_task). Should the service task be drained or
excluded before pf->vf is freed?

[ ... ]

> @@ -503,13 +514,13 @@ static void i40e_release_rdma_qvlist(struct i40e_vf *vf)
>  			next_q_type = FIELD_GET(I40E_VPINT_CEQCTL_NEXTQ_TYPE_MASK,
>  						reg);
>  
> -			reg_idx = ((msix_vf - 1) * vf->vf_id) + (v_idx - 1);
> +			reg_idx = i40e_vc_vpint_lnklist_reg(vf, v_idx);
>  			reg = (next_q_index &
>  			       I40E_VPINT_LNKLSTN_FIRSTQ_INDX_MASK) |
>  			       (next_q_type <<
>  			       I40E_VPINT_LNKLSTN_FIRSTQ_TYPE_SHIFT);
>  
> -			wr32(hw, I40E_VPINT_LNKLSTN(reg_idx), reg);
> +			wr32(hw, reg_idx, reg);

[Severity: Medium]
This isn't a bug introduced by this patch, but what happens here when two
qvlist entries share the same v_idx?

i40e_config_rdma_qvlist() pushes each CEQ at the head of the list, while
i40e_release_rdma_qvlist() walks the entries in the same forward order. With
entries A and B on one vector and an original queue Q:

after configure:    head = B, B.next = A, A.next = Q
release A:          head = Q
release B:          head = A

That leaves the released CEQ A at the head of the vector's list instead of Q.

The comment in include/linux/net/intel/virtchnl.h says multiple CEQs are never
attached to a single vector, but neither virtchnl_vc_validate_vf_msg() nor
i40e_config_rdma_qvlist() enforces that. Should duplicates be rejected, or the
entries released in reverse order?

[Severity: Medium]
This is a pre-existing issue, but where are the CEQ and AEQ interrupt causes
disabled again?

i40e_config_rdma_qvlist() sets I40E_VPINT_CEQCTL_CAUSE_ENA_MASK and
I40E_VPINT_AEQCTL_CAUSE_ENA_MASK. The release path only rewrites the list head
for entries with a valid ceq_idx. It leaves both cause-enable bits set and does
not handle AEQ mappings.

i40e_free_vf_res() also resets only the list heads, and i40e_register.h lists
both control registers as reset by CORER rather than VFR:

	#define I40E_VPINT_AEQCTL(_VF) (0x0002B800 + ((_VF) * 4)) /* _i=0...127 */ /* Reset: CORER */
	#define I40E_VPINT_CEQCTL(_INTVF) (0x00026800 + ((_INTVF) * 4)) /* _i=0...511 */ /* Reset: CORER */

Do both causes stay enabled and routed to the old vector after a successful
release, and across VF resets?

>  		}
>  	}
>  	kfree(vf->qvlist_info);

[Severity: Medium]
This isn't a bug introduced by this patch, but is vf->qvlist_info leaked when
a VF configures an RDMA map and never sends VIRTCHNL_OP_RELEASE_RDMA_IRQ_MAP?

The buffer is freed only here, on the next configure, and in the configure
error path. When SR-IOV is disabled or the PF driver is removed,
i40e_free_vfs() calls i40e_free_vf_res() and i40e_disable_vf_mappings() for
each VF, and then does:

	kfree(pf->vf);
	pf->vf = NULL;

Neither helper frees vf->qvlist_info, so this drops the last pointer to it.

> @@ -571,12 +582,12 @@ i40e_config_rdma_qvlist(struct i40e_vf *vf,
>  
>  		vf->qvlist_info->qv_info[i] = *qv_info;
>  
> -		reg_idx = ((msix_vf - 1) * vf->vf_id) + (v_idx - 1);
> +		reg_idx = i40e_vc_vpint_lnklist_reg(vf, v_idx);
>  		/* We might be sharing the interrupt, so get the first queue
>  		 * index and type, push it down the list by adding the new
>  		 * queue on top. Also link it with the new queue in CEQCTL.
>  		 */
> -		reg = rd32(hw, I40E_VPINT_LNKLSTN(reg_idx));
> +		reg = rd32(hw, reg_idx);

[Severity: Medium]
This is a pre-existing issue, but can this read return the same CEQ that is
about to be linked?

i40e_vc_rdma_qvmap_msg() calls i40e_config_rdma_qvlist() without releasing or
rejecting an existing map, and the old record is simply replaced:

	kfree(vf->qvlist_info);
	size = virtchnl_struct_size(vf->qvlist_info, qv_info,
				    qvlist_info->num_vectors);
	vf->qvlist_info = kzalloc(size, GFP_KERNEL);

If a VF sends the same v_idx and ceq_idx twice with no release in between:

first message:   head = CEQ0, CEQ0.next = Q
second message:  head = CEQ0, CEQ0.next = CEQ0

The CEQ then points at itself and the link to the original LAN queue list is
lost. A later release writes CEQ0 back as the head.

Vectors omitted from the new map also stay linked with no record left to
release them. The same applies to all of the old vectors if the replacement
kzalloc() fails.

Should an existing map be released, or the request rejected, before the record
is replaced?

[Severity: Medium]
This isn't a bug introduced by this patch, but what serializes this
read-modify-write of the list head against a VF reset started from a host ndo
callback?

i40e_vc_rdma_qvmap_msg() tests I40E_VF_STATE_ACTIVE once without a lock. The
following can then run concurrently and write end-of-list to the same
registers:

i40e_ndo_set_vf_mac()
    i40e_vc_reset_vf()
        i40e_reset_vf()
            i40e_cleanup_reset_vf()
                i40e_free_vf_res()

The ndo callbacks take __I40E_VIRTCHNL_OP_PENDING, but the message path never
does. The delays in the reset path narrow the window without waiting for a
running handler.

If the final wr32() in i40e_config_rdma_qvlist() or i40e_release_rdma_qvlist()
lands after i40e_free_vf_res(), does the freshly reset VF keep a stale CEQ or
queue as its list head? With this patch, vector 0 targets the VF's own LNKLST0,
so that register is now part of the race.

[ ... ]

> @@ -591,12 +602,12 @@ i40e_config_rdma_qvlist(struct i40e_vf *vf,
>  			(next_q_idx << I40E_VPINT_CEQCTL_NEXTQ_INDX_SHIFT));
>  			wr32(hw, I40E_VPINT_CEQCTL(reg_idx), reg);

[Severity: High]
Can a VF still overwrite another VF's queue-list head through this write, using
ceq_idx instead of v_idx?

i40e_config_rdma_qvlist() validates only v_idx. The VF-supplied u16 ceq_idx is
compared only with I40E_QUEUE_INVALID_IDX and then used as a register index:

	reg_idx = (msix_vf - 1) * vf->vf_id + qv_info->ceq_idx;

With the configuration from the commit message, VF 1 with four MSI-X vectors:

ceq_idx = 4093
reg_idx = 3 * 1 + 4093 = 4096
address = 0x26800 + 4096 * 4 = 0x2a800

That address is I40E_VPINT_LNKLST0(0), the list head of VF 0. A ceq_idx of
4095 reaches LNKLST0 of VF 2.

Smaller out-of-range values reach the CEQCTL entries of higher-numbered VFs,
and larger ones reach AEQCTL, QINT_RQCTL and QINT_TQCTL.

i40e_release_rdma_qvlist() then reuses the stored ceq_idx for an equally
unbounded rd32() of I40E_VPINT_CEQCTL(reg_idx), and programs the result into
the VF's own list head.

Since the patch aims to stop a VF from altering another VF's queue-list head
through this message, should ceq_idx also be checked against the VF's own
CEQCTL range before it is stored or used?

>  
> -			reg_idx = ((msix_vf - 1) * vf->vf_id) + (v_idx - 1);
> +			reg_idx = i40e_vc_vpint_lnklist_reg(vf, v_idx);
>  			reg = (qv_info->ceq_idx &
>  			       I40E_VPINT_LNKLSTN_FIRSTQ_INDX_MASK) |
>  			       (I40E_QUEUE_TYPE_PE_CEQ <<
>  			       I40E_VPINT_LNKLSTN_FIRSTQ_TYPE_SHIFT);
> -			wr32(hw, I40E_VPINT_LNKLSTN(reg_idx), reg);
> +			wr32(hw, reg_idx, reg);

[Severity: Medium]
This is a pre-existing issue, but what undoes this write if a later entry in
the same message fails validation?

i40e_config_rdma_qvlist() validates and programs entries one at a time. If
entry 0 is valid and entry 1 has v_idx >= num_msix_vectors_vf, the function
jumps to err_free after CEQCTL, the list head and possibly AEQCTL have been
written for entry 0:

	err_free:
		kfree(vf->qvlist_info);
		vf->qvlist_info = NULL;

The VF receives an error, but entry 0's CEQ stays linked and enabled. A later
release cannot remove it, because i40e_release_rdma_qvlist() returns early:

	if (!vf->qvlist_info)
		return;

Could all entries be validated before any register is written?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225110719.158631-1-shawnq1%40163.com
